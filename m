From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.pulumi-aws: fix pythonImportsCheckPhase
Date: Wed, 27 Sep 2023 00:05:24 +0000
Message-ID: <257527.patch.3cc0d91bc911@nixpkgs.nixlore.dev>
In-Reply-To: <257527@nixpkgs.nixlore.dev>
References: <257527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257527/commits/3cc0d91bc9111e8f3473d714ccca73e84e586358
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pulumi-aws/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pulumi-aws/default.nix b/pkgs/development/python-modules/pulumi-aws/default.nix
index dd053d439070..7f97708bbf44 100644
--- a/pkgs/development/python-modules/pulumi-aws/default.nix
+++ b/pkgs/development/python-modules/pulumi-aws/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , fetchpatch
+, setuptools
 , parver
 , pulumi
 , pythonOlder
@@ -27,6 +28,7 @@ buildPythonPackage rec {
   sourceRoot = "${src.name}/sdk/python";
 
   propagatedBuildInputs = [
+    setuptools # needed for 'pkg_resources'
     parver
     pulumi
     semver
