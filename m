From: =?utf-8?q?Antti_Ker=C3=A4nen?= <detegr@rbx.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-functions-core-tools: patch /bin/bash
Date: Fri, 29 Sep 2023 18:37:26 +0000
Message-ID: <258081.patch.a686a1bec186@nixpkgs.nixlore.dev>
In-Reply-To: <258081@nixpkgs.nixlore.dev>
References: <258081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258081/commits/a686a1bec1862baf0059f22c3e5c713f2644be1e
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit binary patches func.dll, that has hardcoded /bin/bash, to
use /bin/sh instead.

Fixes #139102
---
 .../tools/azure-functions-core-tools/default.nix     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
index e187dbf6b393..0c0d2a880a8a 100644
--- a/pkgs/development/tools/azure-functions-core-tools/default.nix
+++ b/pkgs/development/tools/azure-functions-core-tools/default.nix
@@ -11,6 +11,7 @@
   zlib,
   libuuid,
   openssl,
+  python3Packages,
 }: let
   platforms = {
     "aarch64-darwin" = {
@@ -61,6 +62,17 @@ in
       unzip $src
     '';
 
+    postPatch = lib.optionalString stdenv.isLinux ''
+      # Patch hardcoded /bin/bash to /bin/sh in func.dll
+      ${python3Packages.python}/bin/python3 -c '
+bash = b"".join([x.to_bytes(2,"little") for x in b"/bin/bash"])
+sh = b"".join([x.to_bytes(2,"little") for x in b"/bin/sh\x00\x00"])
+with open("func.dll","rb+") as f:
+  patched = f.read().replace(bash, sh)
+  f.seek(0)
+  f.write(patched)'
+  '';
+
     installPhase =
       ''
         mkdir -p $out/bin
