From: "RaHoni" <honisuess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/50] nixos/bacula: Add support for TLS
Date: Fri, 28 Jul 2023 18:39:18 +0000
Message-ID: <245923.patch.8c6d71f9d2ce@nixpkgs.nixlore.dev>
In-Reply-To: <245923@nixpkgs.nixlore.dev>
References: <245923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245923/commits/8c6d71f9d2cea56fa56850538c3ccee76f0ea0c6
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the majority of TLS options used for transport encryption.

This uses a submodule since all resources share the same settings.

The documentation can be found under:
https://www.bacula.org/13.0.x-manuals/en/main/Bacula_TLS_Communications_E.html
---
 .../manual/release-notes/rl-2311.section.md   |   1 +
 nixos/modules/services/backup/bacula.nix      | 136 ++++++++++++++++++
 2 files changed, 137 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 760c58d5050e..3af1a067115d 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -889,6 +889,7 @@ Make sure to also check the many updates in the [Nixpkgs library](#sec-release-2
     };
   };
   ```
+- `bacula` now allows to configure `TLS` for encrypted communication.
 
 - The `qemu-vm.nix` module by default now identifies block devices via
   persistent names available in `/dev/disk/by-*`. Because the rootDevice is
diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
index 5a75a46e5259..7a51f2b1566c 100644
--- a/nixos/modules/services/backup/bacula.nix
+++ b/nixos/modules/services/backup/bacula.nix
@@ -9,6 +9,21 @@ with lib;
 let
   libDir = "/var/lib/bacula";
 
+  yes_no = bool: if bool then "yes" else "no";
+  tls_conf = tls_cfg: optionalString tls_cfg.enable (
+    concatStringsSep
+      "\n"
+      (
+      [''TLS Enable = yes;'']
+      ++ optional (tls_cfg.require != null) ''TLS Require = ${yes_no tls_cfg.require};''
+      ++ optional (tls_cfg.certificate != null) ''TLS Certificate = "${tls_cfg.certificate}";''
+      ++ [''TLS Key = "${tls_cfg.key}";'']
+      ++ optional (tls_cfg.verifyPeer != null) ''TLS Verify Peer = ${yes_no tls_cfg.verifyPeer};''
+      ++ optional (tls_cfg.allowedCN != [ ]) ''TLS Allowed CN = ${concatStringsSep " " (tls_cfg.allowedCN)};''
+      ++ optional (tls_cfg.caCertificateFile != null) ''TLS CA Certificate File = "${tls_cfg.caCertificateFile}";''
+      )
+  );
+
   fd_cfg = config.services.bacula-fd;
   fd_conf = pkgs.writeText "bacula-fd.conf"
     ''
@@ -18,6 +33,7 @@ let
         WorkingDirectory = ${libDir};
         Pid Directory = /run;
         ${fd_cfg.extraClientConfig}
+        ${tls_conf fd_cfg.tls}
       }
 
       ${concatStringsSep "\n" (mapAttrsToList (name: value: ''
@@ -25,6 +41,7 @@ let
         Name = "${name}";
         Password = ${value.password};
         Monitor = ${value.monitor};
+        ${tls_conf value.tls}
       }
       '') fd_cfg.director)}
 
@@ -44,6 +61,7 @@ let
         WorkingDirectory = ${libDir};
         Pid Directory = /run;
         ${sd_cfg.extraStorageConfig}
+        ${tls_conf sd_cfg.tls}
       }
 
       ${concatStringsSep "\n" (mapAttrsToList (name: value: ''
@@ -70,6 +88,7 @@ let
         Name = "${name}";
         Password = ${value.password};
         Monitor = ${value.monitor};
+        ${tls_conf value.tls}
       }
       '') sd_cfg.director)}
 
@@ -90,6 +109,7 @@ let
       Working Directory = ${libDir};
       Pid Directory = /run/;
       QueryFile = ${pkgs.bacula}/etc/query.sql;
+      ${tls_conf dir_cfg.tls}
       ${dir_cfg.extraDirectorConfig}
     }
 
@@ -108,6 +128,88 @@ let
     ${dir_cfg.extraConfig}
     '';
 
+  tlsOptions = {...}:
+  {
+    options = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Specifies if TLS should be enabled if this is false TLS will be
+          completely disabled, even if tls.require is true.
+        '';
+      };
+      require = mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = lib.mdDoc ''
+          Require TLS or TLS-PSK encryption. This directive is ignored unless
+          one of TLS Enable or TLS PSK Enable is set to true.
+          If TLS is not required while TLS or TLS-PSK are enabled, then the
+          Bacula component will connect with other components either with or
+          without TLS or TLS-PSK
+
+          If TLS or TLS-PSK is enabled and TLS is required, then the Bacula
+          component will refuse any connection request that does not use TLS.
+        '';
+      };
+      certificate = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = lib.mdDoc ''
+          The full path and filename of a PEM encoded TLS certificate.
+          It will be used as either a client or server certificate,
+          depending on the connection direction.
+          This directive is required in a server context, but it may
+          not be specified in a client context if TLS Verify Peer is
+          set to `false` in the corresponding server context.
+        '';
+      };
+      key = mkOption {
+        type = types.str;
+        description = lib.mdDoc ''
+          The full path and filename of a PEM encoded TLS
+          private key. It must correspond to the TLS certificate.
+        '';
+      };
+      verifyPeer = mkOption {
+        type = types.nullOr types.bool;
+        default = null;
+        description = lib.mdDoc ''
+          Verify peer certificate. Instructs server to request
+          and verify the client's X.509 certificate. Any client certificate
+          signed by a known-CA will be accepted. Additionally, the client's
+          X509 certificate Common Name must meet the value of the Address
+          directive. If the TLSAllowed CN configuration directive is used,
+          the client's x509 certificate Common Name must also correspond to
+          one of the CN specified in the TLS Allowed CN directive. This directive
+          is valid only for a server and not in client context. Standard from Bacula is 'yes'.
+         '';
+      };
+      allowedCN = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        description = lib.mdDoc ''
+          Common name attribute of allowed peer certificates. This directive
+          is valid for a server and in a client context. If this directive is
+          specified, the peer certificate will be verified against this list.
+          In the case this directive is configured on a server side, the allowed
+          CN list will not be checked if TLS Verify Peer is set to false.
+        '';
+      };
+      caCertificateFile = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = lib.mdDoc ''
+        The full path and filename specifying a PEM encoded TLS CA certificate(s).
+        Multiple certificates are permitted in the file. One of TLS CA Certificate
+        File or TLS CA Certificate Dir are required in a server context, unless TLS
+        verifyPeer is set to no, and are always required in a client context.
+        '';
+      };
+    };
+  };
+
   directorOptions = {...}:
   {
     options = {
@@ -146,6 +248,13 @@ let
           security problems.
         '';
       };
+
+      tls = mkOption {
+        type = types.submodule tlsOptions;
+        description = lib.mdDoc ''
+          TLS Options for the Director in this Configuration.
+        '';
+      };
     };
   };
 
@@ -330,6 +439,16 @@ in {
         type = with types; attrsOf (submodule directorOptions);
       };
 
+
+      tls = mkOption {
+        type = types.submodule tlsOptions;
+        default = { };
+        description = lib.mdDoc ''
+          TLS Options for the File Daemon.
+          Important notice the Backup won't get encrypted.
+        '';
+       };
+
       extraClientConfig = mkOption {
         default = "";
         type = types.lines;
@@ -427,6 +546,14 @@ in {
           console = all
         '';
       };
+      tls = mkOption {
+        type = types.submodule tlsOptions;
+        default = { };
+        description = lib.mdDoc ''
+          TLS Options for the Storage Daemon.
+          Important notice the Backup won't get encrypted.
+        '';
+       };
 
     };
 
@@ -503,6 +630,15 @@ in {
           TODO
         '';
       };
+
+      tls = mkOption {
+        type = types.submodule tlsOptions;
+        default = { };
+        description = lib.mdDoc ''
+          TLS Options for the Director.
+          Important notice the Backup won't get encrypted.
+        '';
+       };
     };
   };
 
