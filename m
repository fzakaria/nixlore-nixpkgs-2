From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshping: fix build on darwin
Date: Sun, 27 Sep 2020 20:07:22 +0000
Message-ID: <98965.patch.e1d834aa09f3@nixpkgs.nixlore.dev>
In-Reply-To: <98965@nixpkgs.nixlore.dev>
References: <98965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98965/commits/e1d834aa09f315894244422c7759268f32f3e3b4
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix hardcoded C++ compiler
---
 pkgs/tools/networking/sshping/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/sshping/default.nix b/pkgs/tools/networking/sshping/default.nix
index 20f0eaa7e471..aa3e57d53f88 100644
--- a/pkgs/tools/networking/sshping/default.nix
+++ b/pkgs/tools/networking/sshping/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ libssh ];
 
   buildPhase = ''
-      g++ -Wall -I ext/ -o bin/sshping src/sshping.cxx -lssh
+      $CXX -Wall -I ext/ -o bin/sshping src/sshping.cxx -lssh
     '';
 
   installPhase = ''
