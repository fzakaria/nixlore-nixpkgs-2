From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kmail: use multiple outputs
Date: Fri, 18 Jun 2021 09:47:50 +0000
Message-ID: <127332.patch.a3839b3c7a30@nixpkgs.nixlore.dev>
In-Reply-To: <127332@nixpkgs.nixlore.dev>
References: <127332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127332/commits/a3839b3c7a30a2629170d30effcdd2c1656ea6df
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a0a30df0e6f7e8b8028e7e0a94ebdd4541169a95)
---
 pkgs/applications/kde/kmail.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/kde/kmail.nix b/pkgs/applications/kde/kmail.nix
index ed051d631b3c..1a33eb2fe203 100644
--- a/pkgs/applications/kde/kmail.nix
+++ b/pkgs/applications/kde/kmail.nix
@@ -101,6 +101,7 @@ mkDerivation {
     kleopatra
     pim-data-exporter
   ];
+  outputs = [ "out" "doc" ];
   propagatedUserEnvPkgs = [ kdepim-runtime kwallet akonadi ];
   postFixup = ''
     wrapProgram "$out/bin/kmail" \
