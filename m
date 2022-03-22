From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] u9fs: fix man page location
Date: Tue, 22 Mar 2022 10:09:41 +0000
Message-ID: <165250.patch.2653dfbbef84@nixpkgs.nixlore.dev>
In-Reply-To: <165250@nixpkgs.nixlore.dev>
References: <165250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165250/commits/2653dfbbef84f6507f1149d7e503d990478b5aba
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By convention man pages need to located at `share/man/man$section/$name.$section`.
---
 pkgs/servers/u9fs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/u9fs/default.nix b/pkgs/servers/u9fs/default.nix
index 60dde01e9c63..69e3c4d1fe4c 100644
--- a/pkgs/servers/u9fs/default.nix
+++ b/pkgs/servers/u9fs/default.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation {
   };
 
   installPhase = ''
-      mkdir -p $out/bin $out/share/man4
-      cp u9fs.man $out/share/man4
+      mkdir -p $out/bin $out/share/man/man4
+      cp u9fs.man $out/share/man/man4/u9fs.4
       cp u9fs $out/bin
     '';
 
