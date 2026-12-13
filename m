From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wpsoffice: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:02:57 +0000
Message-ID: <601767.patch.f4e6373a2c19@nixpkgs.nixlore.dev>
In-Reply-To: <601767@nixpkgs.nixlore.dev>
References: <601767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601767/commits/f4e6373a2c1968897faf537638b59cd54d37b4f8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpsoffice/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/wp/wpsoffice/package.nix b/pkgs/by-name/wp/wpsoffice/package.nix
index 84be82641de5..afbd076b8873 100644
--- a/pkgs/by-name/wp/wpsoffice/package.nix
+++ b/pkgs/by-name/wp/wpsoffice/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   dpkg,
   autoPatchelfHook,
   alsa-lib,
@@ -59,12 +60,16 @@ stdenv.mkDerivation rec {
   unpackCmd = "dpkg -x $src .";
   sourceRoot = ".";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     dpkg
     autoPatchelfHook
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the wps launchers and helper scripts
     alsa-lib
     at-spi2-core
     libtool
