From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python39Packages.django_reversion: add import check, update meta
Date: Wed, 18 Aug 2021 13:15:44 +0000
Message-ID: <134655.patch.c54165ed6c0b@nixpkgs.nixlore.dev>
In-Reply-To: <134655@nixpkgs.nixlore.dev>
References: <134655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134655/commits/c54165ed6c0b3ca8c3e968cad0f52ad54fa048a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django_reversion/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django_reversion/default.nix b/pkgs/development/python-modules/django_reversion/default.nix
index c470c863dfd6..348228a8c028 100644
--- a/pkgs/development/python-modules/django_reversion/default.nix
+++ b/pkgs/development/python-modules/django_reversion/default.nix
@@ -18,10 +18,12 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ django ];
 
+  pythonImportsCheck = [ "reversion" ];
+
   meta = with lib; {
     description = "An extension to the Django web framework that provides comprehensive version control facilities";
     homepage = "https://github.com/etianen/django-reversion";
     license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
   };
-
 }
