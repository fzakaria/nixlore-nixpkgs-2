From: "shadeyg56" <shadeyg56@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] auto-cpufreq: revert Python to default version
Date: Mon, 02 Oct 2023 23:13:12 +0000
Message-ID: <258684.patch.a6e009599ee2@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684/commits/a6e009599ee25fe17ec23f0aff1fcefca2741079
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/auto-cpufreq/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/auto-cpufreq/default.nix b/pkgs/tools/system/auto-cpufreq/default.nix
index 3c882217aac8..2a6cd6fa68b2 100644
--- a/pkgs/tools/system/auto-cpufreq/default.nix
+++ b/pkgs/tools/system/auto-cpufreq/default.nix
@@ -1,6 +1,6 @@
-{ lib, pkgs, python310Packages, fetchFromGitHub, substituteAll }:
+{ lib, pkgs, python3Packages, fetchFromGitHub, substituteAll }:
 
-python310Packages.buildPythonPackage rec {
+python3Packages.buildPythonPackage rec {
   pname = "auto-cpufreq";
   version = "2.0.0";
 
@@ -15,7 +15,7 @@ python310Packages.buildPythonPackage rec {
 
   buildInputs = with pkgs; [ gtk3 ];
 
-  propagatedBuildInputs = with python310Packages; [ setuptools-git-versioning click distro psutil pygobject3 ];
+  propagatedBuildInputs = with python3Packages; [ setuptools-git-versioning click distro psutil pygobject3 ];
 
   doCheck = false;
   pythonImportsCheck = [ "auto_cpufreq" ];
