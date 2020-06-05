From: "David Lum/./Affiliates/Samsung Electronics" <david.lum91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] idris2: Remove redundant conditional statement
Date: Fri, 05 Jun 2020 16:11:41 +0000
Message-ID: <89548.patch.189b0473c638@nixpkgs.nixlore.dev>
In-Reply-To: <89548@nixpkgs.nixlore.dev>
References: <89548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89548/commits/189b0473c6384edbd650720c8b08f5a6b5fb1098
X-GitHub-Login: davlum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/idris2/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index fe74c705e3c6..d2a071b61ddf 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -24,9 +24,6 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=$(out)" ]
     ++ stdenv.lib.optional stdenv.isDarwin "OS=";
-    if builtins.currentSystem == "x86_64-darwin"
-    then [ "PREFIX=$(out)" "OS=" ]
-    else [ "PREFIX=$(out)" ];
 
   # The name of the main executable of pkgs.chez is `scheme`
   buildFlags = [ "bootstrap-build" "SCHEME=scheme" ];
