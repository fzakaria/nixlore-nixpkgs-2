From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] audacious-plugins: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:44:41 +0000
Message-ID: <601499.patch.555c7cf5b82d@nixpkgs.nixlore.dev>
In-Reply-To: <601499@nixpkgs.nixlore.dev>
References: <601499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601499/commits/555c7cf5b82d405d5355133bb8db4e28d986dc1a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audacious-plugins/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/au/audacious-plugins/package.nix b/pkgs/by-name/au/audacious-plugins/package.nix
index cdc42a828ea4..e71637bb07bb 100644
--- a/pkgs/by-name/au/audacious-plugins/package.nix
+++ b/pkgs/by-name/au/audacious-plugins/package.nix
@@ -9,6 +9,7 @@
   flac,
   fluidsynth,
   gdk-pixbuf,
+  gettext,
   lame,
   libbs2b,
   libcddb,
@@ -61,7 +62,11 @@ stdenv.mkDerivation rec {
     ./0001-Set-plugindir-to-PREFIX-lib-audacious.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    gettext
     meson
     ninja
     pkg-config
