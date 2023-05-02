From: "Adam Kirby" <github.com@ak.tidy.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] juicefs: add mount.juicefs symlink
Date: Tue, 02 May 2023 16:59:23 +0000
Message-ID: <229500.patch.5dadfddc58a0@nixpkgs.nixlore.dev>
In-Reply-To: <229500@nixpkgs.nixlore.dev>
References: <229500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229500/commits/5dadfddc58a0aadb9cce0b35b0ead652415c4d3f
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add mount.juicefs symlink so that /etc/fstab can mount juicefs fsType as required to use the NixOS fileSystems option with juicefs
---
 pkgs/tools/filesystems/juicefs/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/filesystems/juicefs/default.nix b/pkgs/tools/filesystems/juicefs/default.nix
index 3ffa678e3995..62565385558e 100644
--- a/pkgs/tools/filesystems/juicefs/default.nix
+++ b/pkgs/tools/filesystems/juicefs/default.nix
@@ -26,6 +26,10 @@ buildGoModule rec {
     rm $out/bin/libjfs
   '';
 
+  postInstall = ''
+    ln -s $out/bin/juicefs $out/bin/mount.juicefs
+  '';
+
   meta = with lib; {
     description = "A distributed POSIX file system built on top of Redis and S3";
     homepage = "https://www.juicefs.com/";
