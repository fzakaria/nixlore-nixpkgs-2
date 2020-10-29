From: "Nicolai Kellerer" <nicolai@kellerer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pyqtgraph: Fix tests on darwin
Date: Thu, 29 Oct 2020 21:05:54 +0000
Message-ID: <102100.patch.dd56df4211e6@nixpkgs.nixlore.dev>
In-Reply-To: <102100@nixpkgs.nixlore.dev>
References: <102100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102100/commits/dd56df4211e6e28b9b2f6916373a978d3c8a88d7
X-GitHub-Login: nbke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/pyqtgraph/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
index a86fcb59f09a..e56164e4b06e 100644
--- a/pkgs/development/python-modules/pyqtgraph/default.nix
+++ b/pkgs/development/python-modules/pyqtgraph/default.nix
@@ -35,7 +35,7 @@ in buildPythonPackage rec {
   checkPhase = ''
     export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
     export QT_QPA_PLATFORM=offscreen
-
+    export DYLD_FRAMEWORK_PATH=/System/Library/Frameworks
     export FONTCONFIG_FILE=${fontsConf}
 
     # disable 6 tests which try to clone https://github.com/pyqtgraph/test-data
