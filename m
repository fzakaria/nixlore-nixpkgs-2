From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/maddy: Add listener and port configuration
Date: Mon, 03 Jan 2022 18:50:03 +0000
Message-ID: <153372.patch.af73947cd165@nixpkgs.nixlore.dev>
In-Reply-To: <153372@nixpkgs.nixlore.dev>
References: <153372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153372/commits/af73947cd165a1d4a807a45219ec15e9d7424880
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/maddy.nix | 257 ++++++++++++++++++++------
 nixos/tests/maddy/tls.nix             |  13 +-
 2 files changed, 202 insertions(+), 68 deletions(-)

diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
index e11a18cc1428..4e8f995d6236 100644
--- a/nixos/modules/services/mail/maddy.nix
+++ b/nixos/modules/services/mail/maddy.nix
@@ -46,57 +46,6 @@ let
       }
     }
 
-    smtp tcp://0.0.0.0:25 {
-      limits {
-        all rate 20 1s
-        all concurrency 10
-      }
-      dmarc yes
-      check {
-        require_mx_record
-        dkim
-        spf
-      }
-      source $(local_domains) {
-        reject 501 5.1.8 "Use Submission for outgoing SMTP"
-      }
-      default_source {
-        destination postmaster $(local_domains) {
-          deliver_to &local_routing
-        }
-        default_destination {
-          reject 550 5.1.1 "User doesn't exist"
-        }
-      }
-    }
-
-    submission tcp://0.0.0.0:587 {
-      limits {
-        all rate 50 1s
-      }
-      auth &local_authdb
-      source $(local_domains) {
-        check {
-            authorize_sender {
-                prepare_email &local_rewrites
-                user_to_email identity
-            }
-        }
-        destination postmaster $(local_domains) {
-            deliver_to &local_routing
-        }
-        default_destination {
-            modify {
-                dkim $(primary_domain) $(local_domains) default
-            }
-            deliver_to &remote_queue
-        }
-      }
-      default_source {
-        reject 501 5.1.8 "Non-local sender domain"
-      }
-    }
-
     target.remote outbound_delivery {
       limits {
         destination rate 20 1s
@@ -127,13 +76,65 @@ let
         }
       }
     }
+  '';
 
-    imap tcp://0.0.0.0:143 {
-      auth &local_authdb
-      storage &local_mailboxes
+  defaultSubmissionConfig = ''
+    limits {
+      all rate 50 1s
     }
+    auth &local_authdb
+    source $(local_domains) {
+      check {
+          authorize_sender {
+              prepare_email &local_rewrites
+              user_to_email identity
+          }
+      }
+      destination postmaster $(local_domains) {
+          deliver_to &local_routing
+      }
+      default_destination {
+          modify {
+              dkim $(primary_domain) $(local_domains) default
+          }
+          deliver_to &remote_queue
+      }
+    }
+    default_source {
+      reject 501 5.1.8 "Non-local sender domain"
+    }
+  '';
+
+  defaultSmtpConfig = ''
+    limits {
+      all rate 20 1s
+      all concurrency 10
+    }
+    dmarc yes
+    check {
+      require_mx_record
+      dkim
+      spf
+    }
+    source $(local_domains) {
+      reject 501 5.1.8 "Use Submission for outgoing SMTP"
+    }
+    default_source {
+      destination postmaster $(local_domains) {
+        deliver_to &local_routing
+      }
+      default_destination {
+        reject 550 5.1.1 "User doesn't exist"
+      }
+    }
+  '';
+
+  defaultImapConfig = ''
+    auth &local_authdb
+    storage &local_mailboxes
   '';
 
+
 in {
   options = {
     services.maddy = {
@@ -321,6 +322,126 @@ in {
         });
       };
 
+      imap = {
+        enable = mkOption {
+          type = types.bool;
+          default = true;
+          description = "Enable Imap connection.";
+        };
+
+        listenAddress = mkOption {
+          description = "Imap listening host";
+          default = "0.0.0.0";
+          type = types.str;
+        };
+
+        port = mkOption {
+          type = types.ints.u16;
+          default = 143;
+          description = "Server port to listen for Imap requests.";
+        };
+
+        tlsEnable = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Enable Imap tls connection.";
+        };
+
+        tlsListenAddress = mkOption {
+          description = "TLS Imap listening host";
+          default = "0.0.0.0";
+          type = types.str;
+        };
+
+        tlsPort = mkOption {
+          type = types.ints.u16;
+          default = 993;
+          description = "Server port to listen for Imap tls requests.";
+        };
+
+        config = mkOption {
+          type = with types; nullOr lines;
+          default = defaultImapConfig;
+          description = ''
+            Default Imap config.
+          '';
+        };
+      };
+
+      smtp = {
+        enable = mkOption {
+          type = types.bool;
+          default = true;
+          description = "Enable Smtp connection.";
+        };
+
+        listenAddress = mkOption {
+          description = "Smtp listening host";
+          default = "0.0.0.0";
+          type = types.str;
+        };
+
+        port = mkOption {
+          type = types.ints.u16;
+          default = 25;
+          description = "Server port to listen for Smtp requests.";
+        };
+
+        config = mkOption {
+          type = with types; nullOr lines;
+          default = defaultSmtpConfig;
+          description = ''
+            Default Smtp config.
+          '';
+        };
+      };
+
+      submission = {
+        enable = mkOption {
+          type = types.bool;
+          default = true;
+          description = "Enable Submission connection.";
+        };
+
+        listenAddress = mkOption {
+          description = "Submission listening host";
+          default = "0.0.0.0";
+          type = types.str;
+        };
+
+        port = mkOption {
+          type = types.ints.u16;
+          default = 587;
+          description = "Server port to listen for Submission requests.";
+        };
+
+        tlsEnable = mkOption {
+          type = types.bool;
+          default = false;
+          description = "Enable Submission tls connection.";
+        };
+
+        tlsListenAddress = mkOption {
+          description = "Submission TLS listening host";
+          default = "0.0.0.0";
+          type = types.str;
+        };
+
+        tlsPort = mkOption {
+          type = types.ints.u16;
+          default = 465;
+          description = "Server port to listen for Submission tls requests.";
+        };
+
+        config = mkOption {
+          type = with types; nullOr lines;
+          default = defaultSubmissionConfig;
+          description = ''
+            Default Submission config.
+          '';
+        };
+      };
+
     };
   };
 
@@ -395,6 +516,24 @@ in {
           tls off
         '' else ""}
 
+        ${optionalString (cfg.smtp.enable) ''
+          smtp tcp://${cfg.smtp.listenAddress}:${toString cfg.smtp.port} {
+            ${cfg.smtp.config}
+          }
+        ''}
+
+        ${optionalString (cfg.imap.enable || cfg.imap.tlsEnable) ''
+          imap ${optionalString (cfg.imap.enable) "tcp://${cfg.imap.listenAddress}:${toString cfg.imap.port}"} ${optionalString (cfg.imap.tlsEnable) "tls://${cfg.imap.tlsListenAddress}:${toString cfg.imap.tlsPort}"} {
+            ${cfg.imap.config}
+          }
+        ''}
+
+        ${optionalString (cfg.submission.enable || cfg.submission.tlsEnable) ''
+          submission ${optionalString (cfg.submission.enable) "tcp://${cfg.submission.listenAddress}:${toString cfg.submission.port}"} ${optionalString (cfg.submission.tlsEnable) "tls://${cfg.submission.tlsListenAddress}:${toString cfg.submission.tlsPort}"} {
+            ${cfg.submission.config}
+          }
+        ''}
+
         ${cfg.config}
       '';
     };
@@ -411,9 +550,13 @@ in {
       ${cfg.group} = { };
     };
 
-    networking.firewall = mkIf cfg.openFirewall {
-      allowedTCPPorts = [ 25 143 587 ];
-    };
+    networking.firewall.allowedTCPPorts = mkMerge [
+      (mkIf cfg.smtp.enable [ cfg.smtp.port ])
+      (mkIf cfg.imap.enable [ cfg.imap.port ])
+      (mkIf cfg.imap.tlsEnable [ cfg.imap.tlsPort ])
+      (mkIf cfg.submission.enable [ cfg.submission.port ])
+      (mkIf cfg.submission.tlsEnable [ cfg.submission.tlsPort ])
+    ];
 
     environment.systemPackages = [
       pkgs.maddy
diff --git a/nixos/tests/maddy/tls.nix b/nixos/tests/maddy/tls.nix
index 44da4cf2a3cf..6e8b35a9aab6 100644
--- a/nixos/tests/maddy/tls.nix
+++ b/nixos/tests/maddy/tls.nix
@@ -26,18 +26,9 @@ in {
             keyPath = "${certs.${domain}.key}";
           }];
         };
-        # Enable TLS listeners. Configuring this via the module is not yet
-        # implemented.
-        config = builtins.replaceStrings [
-          "imap tcp://0.0.0.0:143"
-          "submission tcp://0.0.0.0:587"
-        ] [
-          "imap tls://0.0.0.0:993 tcp://0.0.0.0:143"
-          "submission tls://0.0.0.0:465 tcp://0.0.0.0:587"
-        ] options.services.maddy.config.default;
+        submission.tlsEnable = true;
+        imap.tlsEnable = true;
       };
-      # Not covered by openFirewall yet
-      networking.firewall.allowedTCPPorts = [ 993 465 ];
     };
 
     client = { nodes, ... }: {
