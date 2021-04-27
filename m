From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mayavi: mark as broken
Date: Tue, 27 Apr 2021 14:01:38 +0000
Message-ID: <120870.patch.2affbd5dbd3d@nixpkgs.nixlore.dev>
In-Reply-To: <120870@nixpkgs.nixlore.dev>
References: <120870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120870/commits/2affbd5dbd3dfc69efad5ede29043b7bbee82b55
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

importlib-metadata dependency is missing
---
 pkgs/development/python-modules/mayavi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
index 2fd536609076..3cef41d69db6 100644
--- a/pkgs/development/python-modules/mayavi/default.nix
+++ b/pkgs/development/python-modules/mayavi/default.nix
@@ -41,5 +41,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/enthought/mayavi";
     maintainers = with maintainers; [ knedlsepp ];
     license = licenses.bsdOriginal;
+    # 2021-04-27: importlib-metadata dependency is missing
+    broken = true;
   };
 }
