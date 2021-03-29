From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] fix: move code to preBuild
Date: Mon, 29 Mar 2021 17:04:06 +0000
Message-ID: <117955.patch.ab6b3930ea43@nixpkgs.nixlore.dev>
In-Reply-To: <117955@nixpkgs.nixlore.dev>
References: <117955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117955/commits/ab6b3930ea43cdae4415fcdefbae12c5f3b49f8b
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/nullfs/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/nullfs/default.nix b/pkgs/tools/filesystems/nullfs/default.nix
index 10624b9b3f44..d8da2d546e08 100644
--- a/pkgs/tools/filesystems/nullfs/default.nix
+++ b/pkgs/tools/filesystems/nullfs/default.nix
@@ -19,11 +19,13 @@ stdenv.mkDerivation rec {
   hardeningDisable = [ "pic" "format" ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  buildPhase = ''
+  preBuild = ''
     # workaround for 'permission denied' with M="$src"
     mkdir "$out"
     cp -r "$src" "$out/build"
     chmod +w "$out/build"
+  '';
+  buildPhase = ''
     make -C "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" M="$out/build" modules
   '';
   installPhase = ''
