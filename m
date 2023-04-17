From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] redpanda: 22.3.11 -> 22.3.14
Date: Mon, 17 Apr 2023 15:51:01 +0000
Message-ID: <226665.patch.c239adb58ebf@nixpkgs.nixlore.dev>
In-Reply-To: <226665@nixpkgs.nixlore.dev>
References: <226665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226665/commits/c239adb58ebf46d82691dfeda1dff302c3b14580
X-GitHub-Login: PhilippWendel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/redpanda/default.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/redpanda/default.nix b/pkgs/servers/redpanda/default.nix
index e2a265c0f5ef..f7ec56f333c5 100644
--- a/pkgs/servers/redpanda/default.nix
+++ b/pkgs/servers/redpanda/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchzip }:
 
 let
-  version = "22.3.11";
+  version = "22.3.14";
   platform = if stdenv.isLinux then "linux" else "darwin";
   arch = if stdenv.isAarch64 then "arm" else "amd";
   sha256s = {
-    darwin.amd = "sha256-kwAKxFg7BSNInvsQvFqgtpq8EEwSnmDeDyaF5b8L8SQ=";
-    darwin.arm = "sha256-kH5Ii672SeAIiRcWuAO3oVJVSBWp+r78RmTiR3BaDbg=";
-    linux.amd = "sha256-EKgkRKBrM4+X2YGoP2LpWRHL+fdHu44LYwCZ+O+c5ZY=";
-    linux.arm = "sha256-9b4oerRXjUVUYoswJWtnMBJSQDoCKClf673VjDQFUAw=";
+    darwin.amd = "sha256-X2MrYNP1b3MQc2DfrO3gy7tj3kkKzIfMBejzgFSX1cM=";
+    darwin.arm = "sha256-Z1UkfOYm5LFg9N+m33GhL6NGmsWuX46714u74kF0hvc=";
+    linux.amd = "sha256-77yBtLd2U/CRFDlkmblzQUiuS/ru8Fh0fM5VVqhdHuo=";
+    linux.arm = "sha256-BmjgaVgCjeiJ8jf34lJrTHTbelj01siM7/oqwz/O1i0=";
   };
 in stdenv.mkDerivation rec {
   pname = "redpanda";
@@ -25,12 +25,6 @@ in stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp rpk $out/bin
 
-    ${lib.optionalString stdenv.isLinux ''
-        patchelf \
-          --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-          $out/bin/rpk
-    ''}
-
     runHook postInstall
   '';
 
