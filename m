From: "Giulio De Pasquale" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/build-support/fetchgithub/default.nix
Date: Mon, 22 Nov 2021 11:42:24 +0000
Message-ID: <146991.patch.91b85ff42984@nixpkgs.nixlore.dev>
In-Reply-To: <146991@nixpkgs.nixlore.dev>
References: <146991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146991/commits/91b85ff42984b4f1a96a1fde7a0a5f6b4c16e5fb
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/build-support/fetchgithub/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index c8eea21a9eb0..4aaf45716d8c 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -32,7 +32,6 @@ let
     then {
       inherit deepClone fetchSubmodules; url = "${baseUrl}.git";
     } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
-      # rev is not compulsory for fetchGit.
       // lib.optionalAttrs (rev != null) { inherit rev; }
     else { url = "${baseUrl}/archive/${rev}.tar.gz"; }
   ) // privateAttrs // passthruAttrs // { inherit name; };
