From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] DisnixWebService: compile with OpenJDK8 to retain compatibility with Tomcat 9.x
Date: Tue, 15 Mar 2022 21:21:23 +0000
Message-ID: <164322.patch.e2d0740dfc49@nixpkgs.nixlore.dev>
In-Reply-To: <164322@nixpkgs.nixlore.dev>
References: <164322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164322/commits/e2d0740dfc49c08c77e03d6e21630bdbfab089de
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4206a9bbbafa5bf8af82ae89d58c097e32ee79b5)
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d0e305f2caf..076eb22f5b86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32764,7 +32764,9 @@ with pkgs;
 
   disnixos = callPackage ../tools/package-management/disnix/disnixos { };
 
-  DisnixWebService = callPackage ../tools/package-management/disnix/DisnixWebService { };
+  DisnixWebService = callPackage ../tools/package-management/disnix/DisnixWebService {
+    jdk = jdk8;
+  };
 
   lkproof = callPackage ../tools/typesetting/tex/lkproof { };
 
