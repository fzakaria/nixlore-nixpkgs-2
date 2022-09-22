From: "Matthieu Sozeau" <mattam@mattam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Support dev version of equations
Date: Thu, 22 Sep 2022 12:19:09 +0000
Message-ID: <192431.patch.3604bfdf5bfa@nixpkgs.nixlore.dev>
In-Reply-To: <192431@nixpkgs.nixlore.dev>
References: <192431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192431/commits/3604bfdf5bfad5bcef4956fb21ee83f1c0caf409
X-GitHub-Login: mattam82
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/equations/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/equations/default.nix b/pkgs/development/coq-modules/equations/default.nix
index 9e7032ca86ba..ffe72ad330bc 100644
--- a/pkgs/development/coq-modules/equations/default.nix
+++ b/pkgs/development/coq-modules/equations/default.nix
@@ -63,5 +63,5 @@ with lib; (mkCoqDerivation {
     maintainers = with maintainers; [ jwiegley ];
   };
 }).overrideAttrs (o: {
-  preBuild = "coq_makefile -f _CoqProject -o Makefile${optionalString (versionAtLeast o.version "1.2.1") ".coq"}";
+  preBuild = "coq_makefile -f _CoqProject -o Makefile${optionalString (versionAtLeast o.version "1.2.1" || o.version == "dev") ".coq"}";
 })
