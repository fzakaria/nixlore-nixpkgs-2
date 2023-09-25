From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pulumi-aws: 6.66.3 -> 6.55.0
Date: Mon, 25 Sep 2023 20:17:42 +0000
Message-ID: <257329.patch.cd2ab298bbc9@nixpkgs.nixlore.dev>
In-Reply-To: <257329@nixpkgs.nixlore.dev>
References: <257329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257329/commits/cd2ab298bbc9be7bec67f41167a6f090c58dd3d7
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pulumi-aws/default.nix     | 49 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pulumi-aws/default.nix

diff --git a/pkgs/development/python-modules/pulumi-aws/default.nix b/pkgs/development/python-modules/pulumi-aws/default.nix
deleted file mode 100644
index 6ae572b9cd2a..000000000000
--- a/pkgs/development/python-modules/pulumi-aws/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  parver,
-  pulumi,
-  pythonOlder,
-  semver,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pulumi-aws";
-  # Version is independant of pulumi's.
-  version = "6.66.3";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "pulumi";
-    repo = "pulumi-aws";
-    tag = "v${version}";
-    hash = "sha256-BPL4B0KwXQld+/aPTJKhsFMPEbJByccTj+Zs70b8O6A=";
-  };
-
-  sourceRoot = "${src.name}/sdk/python";
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    parver
-    pulumi
-    semver
-  ];
-
-  # Checks require cloud resources
-  doCheck = false;
-
-  pythonImportsCheck = [ "pulumi_aws" ];
-
-  meta = with lib; {
-    description = "Pulumi python amazon web services provider";
-    homepage = "https://github.com/pulumi/pulumi-aws";
-    changelog = "https://github.com/pulumi/pulumi-aws/releases/tag/${src.tag}";
-    license = licenses.asl20;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f7554dd90ff..2b519ebb4156 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1462,7 +1462,7 @@ self: super: with self; {
 
   pulumi = callPackage ../development/python-modules/pulumi { inherit (pkgs) pulumi; };
 
-  pulumi-aws = callPackage ../development/python-modules/pulumi-aws { };
+  pulumi-aws = pkgs.pulumiPackages.pulumi-aws.sdks.python;
 
   pulumi-aws-native = pkgs.pulumiPackages.pulumi-aws-native.sdks.python;
 
