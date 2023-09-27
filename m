From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.json-home-client: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:12 +0000
Message-ID: <257527.patch.fb10c8101fd7@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/fb10c8101fd7268b46b7dabd1c4edec640ce5c22
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/json-home-client/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/json-home-client/default.nix b/pkgs/development/python-modules/json-home-client/default.nix
index 6b63733505c8..cc74273b1856 100644
--- a/pkgs/development/python-modules/json-home-client/default.nix
+++ b/pkgs/development/python-modules/json-home-client/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , pythonOlder
 # build inputs
+, setuptools
 , typing-extensions
 , uri-template
 }:
@@ -25,6 +26,7 @@ buildPythonPackage rec {
   '';
 
   propagatedBuildInputs = [
+    setuptools # needed for 'pkg_resources'
     typing-extensions
     uri-template
   ];
