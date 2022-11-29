From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.mkdocs-material-extensions: 1.0.3 -> 1.1.1
Date: Tue, 29 Nov 2022 12:49:09 +0000
Message-ID: <203592.patch.ea4c6ba64eb1@nixpkgs.nixlore.dev>
In-Reply-To: <203592@nixpkgs.nixlore.dev>
References: <203592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203592/commits/ea4c6ba64eb17456c14f1bca707726b6745102e3
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 .../mkdocs-material-extensions.nix            | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix b/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
index 2d03c8fa8c5d..494de43e9b8c 100644
--- a/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
+++ b/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
@@ -1,17 +1,27 @@
-{ lib, fetchFromGitHub, buildPythonPackage }:
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, hatchling
+}:
 
-buildPythonPackage rec {
+let 
   pname = "mkdocs-material-extensions";
-  version = "1.0.3";
+  version = "1.1.1";
+in 
+buildPythonPackage {
+  inherit pname version;
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "facelessuser";
     repo = pname;
     rev = version;
-    sha256 = "1mvc13lz16apnli2qcqf0dvlm8mshy47jmz2vp72lja6x8jfq2p3";
+    sha256 = "sha256-FHI6WEQRd/Ff6pmU13f8f0zPSeFhhbmDdk4/0rdIl4I=";
   };
 
-  doCheck = false; # Circular dependency
+  nativeBuildInputs = [
+    hatchling
+  ];
 
   pythonImportsCheck = [ "materialx" ];
 
