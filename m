From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] nix: fix musl build
Date: Wed, 10 Mar 2021 22:29:26 +0000
Message-ID: <115841.patch.da4078e4b7c6@nixpkgs.nixlore.dev>
In-Reply-To: <115841@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841/commits/da4078e4b7c66aeaf6eb13617f9acd3508d12429
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 30d2f3ff8a0d..008060e2bb45 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -37,7 +37,8 @@ common =
 
       VERSION_SUFFIX = suffix;
 
-      outputs = [ "out" "dev" "man" "doc" ];
+      outputs = [ "out" "dev" ]
+        ++ lib.optionals (!stdenv.targetPlatform.isMusl) [ "man" "doc" ];
 
       nativeBuildInputs =
         [ pkg-config ]
@@ -46,9 +47,12 @@ common =
           [ autoreconfHook
             autoconf-archive
             bison flex
-            (lib.getBin lowdown) mdbook
+            (lib.getBin lowdown)
             jq
-           ];
+          ] ++ lib.optionals (is24 && !stdenv.targetPlatform.isMusl) [
+            # rust is currently broken for musl
+            mdbook
+          ];
 
       buildInputs =
         [ curl openssl sqlite xz bzip2 nlohmann_json
@@ -126,6 +130,9 @@ common =
         ++ lib.optionals stdenv.isLinux [
           "--with-sandbox-shell=${sh}/bin/busybox"
         ]
+        ++ lib.optional (stdenv.targetPlatform.isMusl) [
+          "--disable-doc-gen"
+        ]
         ++ lib.optional (
             stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform ? nix && stdenv.hostPlatform.nix ? system
         ) "--with-system=${stdenv.hostPlatform.nix.system}"
@@ -137,7 +144,7 @@ common =
 
       installFlags = [ "sysconfdir=$(out)/etc" ];
 
-      doInstallCheck = true; # not cross
+      doInstallCheck = !stdenv.targetPlatform.isMusl; # not cross
 
       # socket path becomes too long otherwise
       preInstallCheck = lib.optionalString stdenv.isDarwin ''
@@ -161,7 +168,7 @@ common =
         license = lib.licenses.lgpl2Plus;
         maintainers = [ lib.maintainers.eelco ];
         platforms = lib.platforms.unix;
-        outputsToInstall = [ "out" "man" ];
+        outputsToInstall = lib.optionals (!stdenv.targetPlatform.isMusl) [ "out" "man" ];
       };
 
       passthru = {
