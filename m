From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] hwinfo: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:48:35 +0000
Message-ID: <601570.patch.55a2da3e66a3@nixpkgs.nixlore.dev>
In-Reply-To: <601570@nixpkgs.nixlore.dev>
References: <601570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601570/commits/55a2da3e66a3e87ffcb57a5f7dd0878ad5bd5a43
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwinfo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index 196261c9ac3d..e17726e2a0a6 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -16,6 +16,7 @@
   gitUpdater,
   buildPackages,
   perlPackages,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YuSwIF5JwI3NLpn3hCM2x6rGNH+sNN9lz5sQ8sdQOBw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     flex
     validatePkgConfig
@@ -39,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   buildInputs = [
+    bashNonInteractive # Shebang of getsysinfo
     libuuid
     libx86emu
   ];
