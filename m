From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] go_1_13: stop setting GOPATH
Date: Sat, 13 Jun 2020 03:35:20 +0000
Message-ID: <90217.patch.296e584a00e9@nixpkgs.nixlore.dev>
In-Reply-To: <90217@nixpkgs.nixlore.dev>
References: <90217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90217/commits/296e584a00e9590b8d2c67c53921ab081374b2b5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a1e13f6140a568b73c1c36bb9ef79d7876ccaae3

(cherry picked from commit 469f14ceecf94dd13527c9153c25984d674768a7)
---
 pkgs/development/compilers/go/1.13.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.13.nix b/pkgs/development/compilers/go/1.13.nix
index 58786a94efe5..a1052e387ef1 100644
--- a/pkgs/development/compilers/go/1.13.nix
+++ b/pkgs/development/compilers/go/1.13.nix
@@ -230,8 +230,6 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  setupHook = ./setup-hook.sh;
-
   disallowedReferences = [ goBootstrap ];
 
   meta = with stdenv.lib; {
