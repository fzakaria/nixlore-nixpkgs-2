From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/66] python3Packages.deebot-client: fix build on darwin
Date: Sun, 13 Dec 2026 20:13:01 +0000
Message-ID: <601992.patch.d7a96bd940f7@nixpkgs.nixlore.dev>
In-Reply-To: <601992@nixpkgs.nixlore.dev>
References: <601992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601992/commits/d7a96bd940f75a083029baee268a8e55d316bbbf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deebot-client/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/deebot-client/default.nix b/pkgs/development/python-modules/deebot-client/default.nix
index 9d52dcfa548a..1f6a4ad41027 100644
--- a/pkgs/development/python-modules/deebot-client/default.nix
+++ b/pkgs/development/python-modules/deebot-client/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   cachetools,
   cryptography,
+  darwin,
   defusedxml,
   docker,
   fetchFromGitHub,
@@ -20,6 +21,7 @@
   syrupy,
   testfixtures,
   pkgsHostTarget,
+  stdenv,
   xz,
 }:
 
@@ -47,6 +49,10 @@ buildPythonPackage (finalAttrs: {
     pyprojectVersionPatchHook
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # maturin signs copied shared libraries
+    darwin.sigtool
   ];
 
   buildInputs = [
@@ -67,6 +73,8 @@ buildPythonPackage (finalAttrs: {
     orjson
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     docker
     pycountry
