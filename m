From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-utils: pass native rpcsvc-proto to configureFlag
Date: Sat, 12 Dec 2020 16:49:10 +0000
Message-ID: <106763.patch.b991ae0e2811@nixpkgs.nixlore.dev>
In-Reply-To: <106763@nixpkgs.nixlore.dev>
References: <106763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106763/commits/b991ae0e2811231fe265a13abcc8cee7e5ecbb37
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was passing in the targetPlatform's rpcgen binary which exec format errors of
course

Co-authored-by: Matthew Bauer <mjbauer95@gmail.com>
---
 pkgs/os-specific/linux/nfs-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
index 86b0981c5fa3..63a1a0d8f966 100644
--- a/pkgs/os-specific/linux/nfs-utils/default.nix
+++ b/pkgs/os-specific/linux/nfs-utils/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
       "--with-systemd=${placeholder "out"}/etc/systemd/system"
       "--enable-libmount-mount"
       "--with-pluginpath=${placeholder "lib"}/lib/libnfsidmap" # this installs libnfsidmap
-      "--with-rpcgen=${rpcsvc-proto}/bin/rpcgen"
+      "--with-rpcgen=${buildPackages.rpcsvc-proto}/bin/rpcgen"
     ];
 
   patches = lib.optionals stdenv.hostPlatform.isMusl [
