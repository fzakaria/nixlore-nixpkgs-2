From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupytext: fix build by adding `toml` dep
Date: Sun, 08 Nov 2020 16:11:07 +0000
Message-ID: <103148.patch.03bae0ed9657@nixpkgs.nixlore.dev>
In-Reply-To: <103148@nixpkgs.nixlore.dev>
References: <103148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103148/commits/03bae0ed9657edeb145c067c13f673875d4868c9
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we can't upgrade to `1.6.0` yet, since we must first package `markdown-it-py`:
https://github.com/mwouts/jupytext/blob/638895041e5a4c401636905a5dacb602a6b381fa/CHANGELOG.md#160-2020-09-01
---
 pkgs/development/python-modules/jupytext/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jupytext/default.nix b/pkgs/development/python-modules/jupytext/default.nix
index e4b285d4ea73..1d34e503111e 100644
--- a/pkgs/development/python-modules/jupytext/default.nix
+++ b/pkgs/development/python-modules/jupytext/default.nix
@@ -3,6 +3,7 @@
 , nbformat
 , pytest
 , pyyaml
+, toml
 }:
 
 buildPythonPackage rec {
@@ -15,8 +16,9 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    pyyaml
     nbformat
+    pyyaml
+    toml
   ] ++ lib.optionals isPy27 [ mock ]; # why they put it in install_requires, who knows
 
   checkInputs = [
@@ -33,6 +35,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Jupyter notebooks as Markdown documents, Julia, Python or R scripts";
     homepage = "https://github.com/mwouts/jupytext";
+    changelog = "https://github.com/mwouts/jupytext/blob/master/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ timokau ];
   };
