From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] nixos/nghttpx: user,group,{frontend,backend}-{read,write}-timeout
Date: Fri, 11 Aug 2023 18:32:34 +0000
Message-ID: <248568.patch.82532ce8b113@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/82532ce8b1138c6a4ddb8aa14bd4ba9898054c2b
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To configure necessary timeouts and parameterize user/group.
---
 .../services/networking/nghttpx/default.nix   | 23 ++++++---
 .../networking/nghttpx/nghttpx-options.nix    | 50 +++++++++++++++++++
 2 files changed, 65 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/nghttpx/default.nix b/nixos/modules/services/networking/nghttpx/default.nix
index b8a0a24e3aad..a26a7e929ecb 100644
--- a/nixos/modules/services/networking/nghttpx/default.nix
+++ b/nixos/modules/services/networking/nghttpx/default.nix
@@ -70,7 +70,7 @@ let
     ${lib.optionalString (null != cfg.tls) ("private-key-file="+cfg.tls.key)}
     ${lib.optionalString (null != cfg.tls) ("certificate-file="+cfg.tls.crt)}
 
-    user=nghttpx
+    user=${cfg.user}
 
     ${lib.concatMapStringsSep "\n" renderFrontend cfg.frontends}
     ${lib.concatMapStringsSep "\n" renderBackend  cfg.backends}
@@ -81,6 +81,11 @@ let
     workers=${builtins.toString cfg.workers}
     rlimit-nofile=${builtins.toString cfg.rlimit-nofile}
 
+    frontend-read-timeout=${cfg.frontend-read-timeout}
+    frontend-write-timeout=${cfg.frontend-write-timeout}
+    backend-read-timeout=${cfg.backend-read-timeout}
+    backend-write-timeout=${cfg.backend-write-timeout}
+
     ${lib.optionalString cfg.single-thread "single-thread=yes"}
     ${lib.optionalString cfg.single-process "single-process=yes"}
 
@@ -92,13 +97,15 @@ in
   ];
 
   config = lib.mkIf cfg.enable {
-
-    users.groups.nghttpx = { };
-    users.users.nghttpx = {
-      group = config.users.groups.nghttpx.name;
-      isSystemUser = true;
-    };
-
+    users.users =
+      lib.mkIf
+        (cfg.user == "nghttpx")
+        { nghttpx.group = cfg.group; nghttpx.isSystemUser = true; };
+
+    users.groups =
+      lib.mkIf
+        (cfg.group == "nghttpx")
+        { nghttpx = { }; };
 
     systemd.services = {
       nghttpx = {
diff --git a/nixos/modules/services/networking/nghttpx/nghttpx-options.nix b/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
index 51f1d081b971..708c06b58e20 100644
--- a/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
+++ b/nixos/modules/services/networking/nghttpx/nghttpx-options.nix
@@ -62,6 +62,24 @@
       '';
     };
 
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "nghttpx";
+      description = ''
+        User to drop privileges to.
+
+        Please see https://nghttp2.org/documentation/nghttpx.1.html#cmdoption-nghttpx--user
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "nghttpx";
+      description = ''
+        Group to drop privileges to.
+      '';
+    };
+
     single-process = lib.mkOption {
       type        = lib.types.bool;
       default     = false;
@@ -138,5 +156,37 @@
         Please see https://nghttp2.org/documentation/nghttpx.1.html#cmdoption-nghttpx--rlimit-nofile
       '';
     };
+
+    backend-read-timeout = lib.mkOption {
+      type = lib.types.str;
+      default = "1m";
+      description = ''
+        Specify read timeout for backend connection.
+      '';
+    };
+
+    backend-write-timeout = lib.mkOption {
+      type = lib.types.str;
+      default = "30s";
+      description = ''
+        Specify write timeout for backend connection.
+      '';
+    };
+
+    frontend-read-timeout = lib.mkOption {
+      type = lib.types.str;
+      default = "1m";
+      description = ''
+        Specify read timeout for HTTP/1.1 frontend connection
+      '';
+    };
+
+    frontend-write-timeout = lib.mkOption {
+      type = lib.types.str;
+      default = "30s";
+      description = ''
+        Specify write timeout for all frontend connections
+      '';
+    };
   };
 }
