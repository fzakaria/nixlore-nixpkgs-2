From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix cross compilation and enable documentation
Date: Wed, 28 Jul 2021 18:55:21 +0000
Message-ID: <131826.c888543196@nixpkgs.nixlore.dev>
In-Reply-To: <131826@nixpkgs.nixlore.dev>
References: <131826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131826#issuecomment-888543196
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about this instead?

```patch
diff --git a/pkgs/development/tools/knightos/scas/default.nix b/pkgs/development/tools/knightos/scas/default.nix
index 255ecf798d8..c62cd3cda73 100644
--- a/pkgs/development/tools/knightos/scas/default.nix
+++ b/pkgs/development/tools/knightos/scas/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, lib, stdenv, cmake }:
+{ fetchFromGitHub, lib, stdenv, cmake, buildPackages }:
 
 stdenv.mkDerivation rec {
   pname = "scas";
@@ -13,8 +13,16 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DSCAS_LIBRARY=1" ];
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace "TARGETS scas scdump scwrap" "TARGETS scas scdump scwrap generate_tables"
+  '';
+
   strictDeps = true;
 
+  depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    buildPackages.knightos-scas
+  ];
   nativeBuildInputs = [ cmake ];
 
   meta = with lib; {
```

Might need some darwin fixes, but this does the following:

- Build tools for native
- Use native tools for cross-compilation

It would be nicer to move the generate_tables to a separate output, but this is already a good start, I think.
