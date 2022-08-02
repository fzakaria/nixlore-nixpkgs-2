From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.yara-python: re-enable python2 support
Date: Tue, 02 Aug 2022 09:25:49 +0000
Message-ID: <184782.patch.2a8367b7355e@nixpkgs.nixlore.dev>
In-Reply-To: <184782@nixpkgs.nixlore.dev>
References: <184782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184782/commits/2a8367b7355ed1cac71a2f74bab8c6ab70bf2810
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yara-python/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/yara-python/default.nix b/pkgs/development/python-modules/yara-python/default.nix
index 8d5892979e1f..2f2df0e3c784 100644
--- a/pkgs/development/python-modules/yara-python/default.nix
+++ b/pkgs/development/python-modules/yara-python/default.nix
@@ -11,8 +11,6 @@ buildPythonPackage rec {
   version = "4.2.0";
   format = "setuptools";
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "VirusTotal";
     repo = "yara-python";
@@ -44,6 +42,6 @@ buildPythonPackage rec {
     description = "Python interface for YARA";
     homepage = "https://github.com/VirusTotal/yara-python";
     license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
+    maintainers = with maintainers; [ fab emilytrau ];
   };
 }
