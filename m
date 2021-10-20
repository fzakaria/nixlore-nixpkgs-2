From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtorrent: enable paralell building
Date: Wed, 20 Oct 2021 08:14:56 +0000
Message-ID: <142318.patch.7a34492ea451@nixpkgs.nixlore.dev>
In-Reply-To: <142318@nixpkgs.nixlore.dev>
References: <142318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142318/commits/7a34492ea451b8133262d134cc87f79402d11fef
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 16-core machine build speeds up from 90s to 19s (~4.7x).
---
 pkgs/tools/networking/p2p/rtorrent/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/p2p/rtorrent/default.nix b/pkgs/tools/networking/p2p/rtorrent/default.nix
index 20f9cec6f5fe..ead7d9f79fb5 100644
--- a/pkgs/tools/networking/p2p/rtorrent/default.nix
+++ b/pkgs/tools/networking/p2p/rtorrent/default.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-xmlrpc-c" "--with-posix-fallocate" ];
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     mkdir -p $out/share/man/man1 $out/share/doc/rtorrent
     mv doc/old/rtorrent.1 $out/share/man/man1/rtorrent.1
