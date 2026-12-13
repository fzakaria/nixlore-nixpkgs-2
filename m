From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cmus: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:39:21 +0000
Message-ID: <601788.patch.5c1e6163b999@nixpkgs.nixlore.dev>
In-Reply-To: <601788@nixpkgs.nixlore.dev>
References: <601788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601788/commits/5c1e6163b999e928200f67fe988a2c3d8bcf458a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmus/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cm/cmus/package.nix b/pkgs/by-name/cm/cmus/package.nix
index ab1d92cca55f..c4243bcb1e07 100644
--- a/pkgs/by-name/cm/cmus/package.nix
+++ b/pkgs/by-name/cm/cmus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   ncurses,
   pkg-config,
   libiconv,
@@ -138,8 +139,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8hgibGtkiwzenMI9YImIApRmw2EzTwE6RhglALpUkp4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
+    bashNonInteractive # Shebang of cmus-status-display
     ncurses
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
