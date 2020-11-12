From: "Akira Komamura" <akira.komamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse-overlayfs: Propagate fuse3
Date: Thu, 12 Nov 2020 13:13:59 +0000
Message-ID: <103608.patch.a42054fff13b@nixpkgs.nixlore.dev>
In-Reply-To: <103608@nixpkgs.nixlore.dev>
References: <103608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103608/commits/a42054fff13b36eb7da55ff5aa76d3f17bdf261c
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/fuse-overlayfs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/filesystems/fuse-overlayfs/default.nix b/pkgs/tools/filesystems/fuse-overlayfs/default.nix
index 7e6bd7440b30..08f1af7d288c 100644
--- a/pkgs/tools/filesystems/fuse-overlayfs/default.nix
+++ b/pkgs/tools/filesystems/fuse-overlayfs/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ fuse3 ];
 
+  propagateBuildInputs = [ fuse3 ];
+
   passthru.tests = { inherit (nixosTests) podman; };
 
   meta = with stdenv.lib; {
