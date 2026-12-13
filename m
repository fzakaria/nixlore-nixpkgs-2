From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] taglib: patch the taglib-config shebang for the build platform
Date: Sun, 13 Dec 2026 20:17:11 +0000
Message-ID: <601995.patch.9df8e95c1458@nixpkgs.nixlore.dev>
In-Reply-To: <601995@nixpkgs.nixlore.dev>
References: <601995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601995/commits/9df8e95c14580edc8f9e21c1a426b147d1b9f679
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taglib/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ta/taglib/package.nix b/pkgs/by-name/ta/taglib/package.nix
index 5ffaa2c167b8..4e58f527edae 100644
--- a/pkgs/by-name/ta/taglib/package.nix
+++ b/pkgs/by-name/ta/taglib/package.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
+  # taglib-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/taglib-config
+  '';
+
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = {
