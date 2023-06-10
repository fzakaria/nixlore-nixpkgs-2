From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pacup: 1.1.0 -> 2.0.0
Date: Sat, 10 Jun 2023 20:21:04 +0000
Message-ID: <237110.patch.88afee92ac20@nixpkgs.nixlore.dev>
In-Reply-To: <237110@nixpkgs.nixlore.dev>
References: <237110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237110/commits/88afee92ac2018234c7ed5348717f5c59f89ef62
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: pacstall/pacup@refs/tags/2.0.0...2.0.0

Changelog: https://github.com/pacstall/pacup/releases/tag/2.0.0
---
 .../package-management/pacup/default.nix      | 32 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/package-management/pacup/default.nix b/pkgs/tools/package-management/pacup/default.nix
index 288f3affe72c..70c1fba6c698 100644
--- a/pkgs/tools/package-management/pacup/default.nix
+++ b/pkgs/tools/package-management/pacup/default.nix
@@ -1,28 +1,35 @@
 { lib
 , fetchFromGitHub
 , python3
-, buildPythonApplication
-, poetry-core
-, httpx
-, rich
-, typer
-, packaging
 }:
-buildPythonApplication rec {
+
+python3.pkgs.buildPythonApplication rec {
   name = "pacup";
-  version = "1.1.0";
+  version = "2.0.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "pacstall";
     repo = name;
-    rev = version;
-    hash = "sha256-Hl/Gq/cZz4RGYKTuyDlrhATAUYEzKEuYIm0JdToN/ZY=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-ItO38QyxNHftKPQZAPO7596ddBfX0a1nfVVqgx7BfwI=";
   };
 
-  nativeBuildInputs = with python3; [ poetry-core ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'httpx = ">=0.24,<0.25"' 'httpx = "*"'
+  '';
+
+  nativeBuildInputs = with python3.pkgs; [
+    poetry-core
+  ];
 
-  propagatedBuildInputs = with python3; [ httpx rich typer packaging ];
+  propagatedBuildInputs = with python3.pkgs; [
+    httpx
+    rich
+    typer
+    packaging
+  ];
 
   meta = with lib; {
     description = "Help maintainers update pacscripts";
@@ -31,6 +38,7 @@ buildPythonApplication rec {
       It semi-automates the tedious task of updating pacscripts, and aims to make it a fun process for the maintainer!
     '';
     homepage = "https://github.com/pacstall/pacup";
+    changelog = "https://github.com/pacstall/pacup/releases/tag/${version}";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ zahrun ];
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e504c51c0d82..645d16b7bc99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -933,7 +933,7 @@ with pkgs;
 
   pacproxy = callPackage ../tools/networking/pacproxy { };
 
-  pacup = python3Packages.callPackage ../tools/package-management/pacup { };
+  pacup = callPackage ../tools/package-management/pacup { };
 
   perseus-cli = callPackage ../development/tools/perseus-cli {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
