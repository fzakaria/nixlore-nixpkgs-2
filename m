From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uqm: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:02:57 +0000
Message-ID: <601511.patch.a5ce1ae62b1c@nixpkgs.nixlore.dev>
In-Reply-To: <601511@nixpkgs.nixlore.dev>
References: <601511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601511/commits/a5ce1ae62b1c9fa78e5ae90c284e1ef3bd6aec00
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uq/uqm/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uq/uqm/package.nix b/pkgs/by-name/uq/uqm/package.nix
index 82bd61c48c59..c3dc673fa76e 100644
--- a/pkgs/by-name/uq/uqm/package.nix
+++ b/pkgs/by-name/uq/uqm/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   fetchFromGitHub,
   pkg-config,
+  bashNonInteractive,
   libGLU,
   libGL,
   SDL2,
@@ -76,8 +77,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "RM087H6VabQRettNd/FSKJCXJWYmc5GuCWMUhdIx2Lk=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    # sdl2-config and libmikmod-config, which build/unix/config_proginfo_host runs
+    SDL2
+    libmikmod
+  ];
   buildInputs = [
+    bashNonInteractive # Shebang of uqm
     SDL2
     libpng
     libvorbis
