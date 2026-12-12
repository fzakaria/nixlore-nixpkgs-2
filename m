From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tuxclocker-plugins: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:12:03 +0000
Message-ID: <601519.patch.54a81194af14@nixpkgs.nixlore.dev>
In-Reply-To: <601519@nixpkgs.nixlore.dev>
References: <601519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601519/commits/54a81194af14c7f1e8603cd87bf5eebc4a0a6324
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxclocker-plugins/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tu/tuxclocker-plugins/package.nix b/pkgs/by-name/tu/tuxclocker-plugins/package.nix
index 7f01388cdd20..16ad5e0c5edb 100644
--- a/pkgs/by-name/tu/tuxclocker-plugins/package.nix
+++ b/pkgs/by-name/tu/tuxclocker-plugins/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation {
 
   pname = "tuxclocker-plugins";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     gettext
     meson
@@ -28,6 +31,8 @@ stdenv.mkDerivation {
     boost
     libdrm
     openssl
+    # Embedded libpython of the AMD plugin
+    (python3.withPackages (p: [ p.hwdata ]))
   ];
 
   mesonFlags = [
