From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dmenu-wayland: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:02:53 +0000
Message-ID: <601767.patch.5b24d1d05473@nixpkgs.nixlore.dev>
In-Reply-To: <601767@nixpkgs.nixlore.dev>
References: <601767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601767/commits/5b24d1d05473158d1b8076470e571460629a84c4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmenu-wayland/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/dm/dmenu-wayland/package.nix b/pkgs/by-name/dm/dmenu-wayland/package.nix
index 7a2ae1fadf0b..92c44895403c 100644
--- a/pkgs/by-name/dm/dmenu-wayland/package.nix
+++ b/pkgs/by-name/dm/dmenu-wayland/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   meson,
   ninja,
+  bashNonInteractive,
   cairo,
   pango,
   pkg-config,
@@ -33,6 +34,8 @@ stdenv.mkDerivation {
   ];
 
   depsBuildBuild = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     meson
     ninja
@@ -41,6 +44,7 @@ stdenv.mkDerivation {
     wayland-scanner
   ];
   buildInputs = [
+    bashNonInteractive # Shebang of dmenu-wl_run
     cairo
     pango
     wayland-protocols
