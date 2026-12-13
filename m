From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rmlint: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 21:27:29 +0000
Message-ID: <602052.patch.9a57cb5efce7@nixpkgs.nixlore.dev>
In-Reply-To: <602052@nixpkgs.nixlore.dev>
References: <602052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602052/commits/9a57cb5efce7a7f3cdd1766cc48ac6e0c9f5aebc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmlint/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
index b69391346a0d..daaad7d13915 100644
--- a/pkgs/by-name/rm/rmlint/package.nix
+++ b/pkgs/by-name/rm/rmlint/package.nix
@@ -4,6 +4,7 @@
   cairo,
   elfutils,
   fetchFromGitHub,
+  gettext,
   glib,
   gobject-introspection,
   gtksourceview4,
@@ -36,7 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./scons-nix-env.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    gettext # msgfmt
     pkg-config
     python3Packages.sphinx
     scons
