From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.robotsuite: fix stale substitute
Date: Sun, 21 Aug 2022 20:40:47 +0000
Message-ID: <187786.patch.96a8cd2bd337@nixpkgs.nixlore.dev>
In-Reply-To: <187786@nixpkgs.nixlore.dev>
References: <187786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187786/commits/96a8cd2bd337d31589bd2999f0ad3e5d9d1913b6
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/robotsuite/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/robotsuite/default.nix b/pkgs/development/python-modules/robotsuite/default.nix
index 380e8fbb68f7..cc5f6672f01b 100644
--- a/pkgs/development/python-modules/robotsuite/default.nix
+++ b/pkgs/development/python-modules/robotsuite/default.nix
@@ -25,11 +25,6 @@ buildPythonPackage rec {
     lxml
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace robotframework-python3 robotframework
-  '';
-
   checkInputs = [
     pytestCheckHook
   ];
