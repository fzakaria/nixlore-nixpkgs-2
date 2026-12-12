From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cuetools: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 20:02:55 +0000
Message-ID: <601511.patch.cd7757691bb4@nixpkgs.nixlore.dev>
In-Reply-To: <601511@nixpkgs.nixlore.dev>
References: <601511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601511/commits/cd7757691bb41111697e1aba20f929a936bc88e1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cuetools/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/cuetools/package.nix b/pkgs/by-name/cu/cuetools/package.nix
index 897eb590cce8..d62ca4cf4315 100644
--- a/pkgs/by-name/cu/cuetools/package.nix
+++ b/pkgs/by-name/cu/cuetools/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  bashNonInteractive,
   bison,
   flac,
   flex,
@@ -21,15 +22,22 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "02ksv1ahf1v4cr2xbclsfv5x17m9ivzbssb5r8xjm97yh8a7spa3";
   };
 
-  nativeBuildInputs = [ autoreconfHook ];
+  strictDeps = true;
+  __structuredAttrs = true;
 
-  buildInputs = [
+  nativeBuildInputs = [
+    autoreconfHook
     bison
-    flac
     flex
+  ];
+
+  buildInputs = [
+    flac
     id3v2
     vorbis-tools
-  ];
+  ]
+  # Shebang of cuetag.sh
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive;
 
   postInstall = ''
     # add link for compatibility with Debian-based distros, which package `cuetag.sh` as `cuetag`
