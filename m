From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.nbdev: unbreak
Date: Fri, 17 Mar 2023 19:02:14 +0000
Message-ID: <221711.patch.798e414d3e11@nixpkgs.nixlore.dev>
In-Reply-To: <221711@nixpkgs.nixlore.dev>
References: <221711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221711/commits/798e414d3e11079b49f639dc6dd7de7515a56d60
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add missing pyyaml and quarto dependencies.
---
 pkgs/development/python-modules/nbdev/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nbdev/default.nix b/pkgs/development/python-modules/nbdev/default.nix
index c47508918a8d..b2e97efa6538 100644
--- a/pkgs/development/python-modules/nbdev/default.nix
+++ b/pkgs/development/python-modules/nbdev/default.nix
@@ -8,6 +8,8 @@
 , watchdog
 , execnb
 , ghapi
+, pyyaml
+, quarto
 , pythonOlder
 }:
 
@@ -22,7 +24,18 @@ buildPythonPackage rec {
     sha256 = "sha256-ITMCmuAb1lXONbP5MREpk8vfNSztoTEmT87W1o+fbIU=";
   };
 
-  propagatedBuildInputs = [ fastprogress fastcore asttokens astunparse watchdog execnb ghapi ];
+  propagatedBuildInputs = [
+    fastprogress
+    fastcore
+    asttokens
+    astunparse
+    watchdog
+    execnb
+    ghapi
+    pyyaml
+    quarto
+  ];
+
   # no real tests
   doCheck = false;
   pythonImportsCheck = [ "nbdev" ];
