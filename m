From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jellyfin-ffmpeg: fix build
Date: Wed, 31 Aug 2022 20:02:42 +0000
Message-ID: <189170.patch.da70aed860cd@nixpkgs.nixlore.dev>
In-Reply-To: <189170@nixpkgs.nixlore.dev>
References: <189170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189170/commits/da70aed860cdf0188cfc7216b6bfc4153c876127
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/jellyfin-ffmpeg/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
index 1f422d9d6336..07ea4af2b90f 100644
--- a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
+++ b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
@@ -2,6 +2,7 @@
 , nv-codec-headers-11
 , fetchFromGitHub
 , lib
+, fetchpatch
 }:
 
 (ffmpeg_5-full.override {
@@ -21,6 +22,15 @@
     "--disable-ptx-compression" # https://github.com/jellyfin/jellyfin/issues/7944#issuecomment-1156880067
   ];
 
+  patches = old.patches ++ [
+    # fixed in upstream ffmpeg 5.1.1 https://trac.ffmpeg.org/ticket/9841
+    (fetchpatch {
+      name = "rename-imf-fate-target.patch";
+      url = "https://github.com/FFmpeg/FFmpeg/commit/80d1b8938eb227f0e9efde91050836b1e9a051a9.patch";
+      sha256 = "sha256-weUbLKSQ9iRYSQ3hgXcVpo8jfKajpXK21qD1GrZYHYQ=";
+    })
+  ];
+
   postPatch = ''
     for file in $(cat debian/patches/series); do
       patch -p1 < debian/patches/$file
