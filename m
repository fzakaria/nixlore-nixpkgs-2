From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.mkdocs: remove unnecessary postPatch step
Date: Sun, 23 Jan 2022 17:39:12 +0000
Message-ID: <156347.patch.173a62e89073@nixpkgs.nixlore.dev>
In-Reply-To: <156347@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347/commits/173a62e890737bb5195bd308095762d05f5690f4
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mkdocs/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
index e863c6e7a3c0..a9c9591abfac 100644
--- a/pkgs/development/python-modules/mkdocs/default.nix
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -61,11 +61,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  postPatch = ''
-    # Remove test due to missing requirement
-    rm mkdocs/tests/theme_tests.py
-  '';
-
   pytestFlagsArray = [ "mkdocs/tests/*.py" ];
 
   disabledTests = [
