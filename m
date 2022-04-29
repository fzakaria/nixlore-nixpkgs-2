From: "shirenn" <shirenn@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/postfix: Add the option to use the postscreen daemon in front of smtpd
Date: Fri, 29 Apr 2022 11:55:31 +0000
Message-ID: <170899.patch.8c57ba0d387e@nixpkgs.nixlore.dev>
In-Reply-To: <170899@nixpkgs.nixlore.dev>
References: <170899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170899/commits/8c57ba0d387e5a0fb41cdbfb5a9d4b9cfa420932
X-GitHub-Login: shirenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently when configuring postfix with services.postfix, there is no option to
enable the postscreen daemon in front of smtpd. This commits adds the options
enablePostscreen that setups the daemon necessary to run postscreen as laid out
in the postfix documentation here
https://www.postfix.org/POSTSCREEN_README.html.

Signed-off-by: shirenn <shirenn@crans.org>
---
 nixos/modules/services/mail/postfix.nix | 30 ++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index da14b6eef7ed..05f4759b9a55 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -24,6 +24,8 @@ let
     optionals (cfg.dnsBlacklists != [])
       (map (s: "reject_rbl_client " + s) cfg.dnsBlacklists);
 
+  useSmtp = cfg.enableSmtp || cfg.enablePostscreen;
+
   clientRestrictions = concatStringsSep ", " (clientAccess ++ dnsBl);
 
   mainCf = let
@@ -276,6 +278,14 @@ in
         description = "Whether to enable smtp in master.cf.";
       };
 
+      enablePostscreen = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Wether to enable postscreen in master.cf. This implies enableSmtp = true.
+        '';
+      };
+
       enableSubmission = mkOption {
         type = types.bool;
         default = false;
@@ -927,13 +937,31 @@ in
             mkKeyVal = opt: val: [ "-o" (opt + "=" + val) ];
           in concatLists (mapAttrsToList mkKeyVal cfg.submissionOptions);
         };
-      } // optionalAttrs cfg.enableSmtp {
+      } // optionalAttrs useSmtp && !(cfg.enablePostscreen) {
         smtp_inet = {
           name = "smtp";
           type = "inet";
           private = false;
           command = "smtpd";
         };
+      } // optionalAttrs useSmtp && cfg.enablePostscreen {
+        smtpd = {
+          type = "pass";
+        };
+        smtp_inet = {
+          name = "smtp";
+          type = "inet";
+          private = false;
+          command = "smtpd";
+          maxproc = 1;
+        };
+        tlsproxy = {
+          maxproc = 0;
+        };
+        dnsblog = {
+          maxproc = 0;
+        };
+      } // optionalAttrs useSmtp {
         smtp = {};
         relay = {
           command = "smtp";
