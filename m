From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchzip: allow adding an extension
Date: Tue, 06 Apr 2021 12:57:45 +0000
Message-ID: <118662.patch.18643a61740f@nixpkgs.nixlore.dev>
In-Reply-To: <118662@nixpkgs.nixlore.dev>
References: <118662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118662/commits/18643a61740f208bde397677da1f0b732a763543
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows fetchzip to handle zips/tarballs/etc without a filename
extension indicating their type, at least with manual intervention. A
better approach may be to use `file` to detect the type of the file.
---
 pkgs/build-support/fetchzip/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index b00983772e4b..eeaba3f6ddfe 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -12,6 +12,7 @@
 , url
 , extraPostFetch ? ""
 , name ? "source"
+, extension ? ""
 , ... } @ args:
 
 (fetchurl ({
@@ -27,7 +28,7 @@
       mkdir "$unpackDir"
       cd "$unpackDir"
 
-      renamed="$TMPDIR/${baseNameOf url}"
+      renamed="$TMPDIR/${baseNameOf url}${extension}"
       mv "$downloadedFile" "$renamed"
       unpackFile "$renamed"
     ''
