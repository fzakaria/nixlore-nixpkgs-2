From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfsutils: avoid hard links
Date: Thu, 25 Feb 2021 16:11:45 +0000
Message-ID: <114370.patch.018a400e5334@nixpkgs.nixlore.dev>
In-Reply-To: <114370@nixpkgs.nixlore.dev>
References: <114370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114370/commits/018a400e5334ae742d3e8070057dcd9b2d48ad1a
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NAR archive format we use for cache.nixos.org does not preserve the
information that some files might be hard links to each other.

However, the squashfs format does preserve this information, which means
when creating a squashfs image containing nix store paths that contain
hard links, the squashfs image would be different depending on whether
that nix store path was fetched from cache.nixos.org or built locally.

For this reason I think we should avoid hard links in the nix store.
For more background see https://github.com/NixOS/nixpkgs/issues/114331
---
 pkgs/tools/filesystems/jfsutils/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/filesystems/jfsutils/default.nix b/pkgs/tools/filesystems/jfsutils/default.nix
index fadc639fbf63..f23b982018ca 100644
--- a/pkgs/tools/filesystems/jfsutils/default.nix
+++ b/pkgs/tools/filesystems/jfsutils/default.nix
@@ -24,6 +24,14 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ libuuid ];
 
+  # Replace hard links with symlinks for reproducibility
+  postFixup = ''
+    rm $out/bin/fsck.jfs
+    ln -s ./jfs_fsck $out/bin/fsck.jfs
+    rm $out/bin/mkfs.jfs
+    ln -s ./jfs_mkfs $out/bin/mkfs.jfs
+  '';
+
   meta = with lib; {
     description = "IBM JFS utilities";
     homepage = "http://jfs.sourceforge.net";
