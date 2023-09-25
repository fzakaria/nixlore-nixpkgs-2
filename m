From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pulumiPackages.pulumi-aws: init at 6.55.0
Date: Mon, 25 Sep 2023 20:17:41 +0000
Message-ID: <257329.patch.7f1771322dee@nixpkgs.nixlore.dev>
In-Reply-To: <257329@nixpkgs.nixlore.dev>
References: <257329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257329/commits/7f1771322deef00e9abc6fdaac34a671b089d339
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi-packages/base.nix     | 14 +++++++++
 pkgs/tools/admin/pulumi-packages/default.nix  |  1 +
 .../admin/pulumi-packages/pulumi-aws.nix      | 29 +++++++++++++++++++
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/admin/pulumi-packages/pulumi-aws.nix

diff --git a/pkgs/tools/admin/pulumi-packages/base.nix b/pkgs/tools/admin/pulumi-packages/base.nix
index 5f5857f1a1fd..46d580643411 100644
--- a/pkgs/tools/admin/pulumi-packages/base.nix
+++ b/pkgs/tools/admin/pulumi-packages/base.nix
@@ -25,6 +25,20 @@ let
         "-s"
         "-w"
       ] ++ extraLdflags;
+
+      # scripts/upstream.sh and Makefile have unwanted dependencies. Just apply
+      # patches manually if needed.
+      postPatch = ''
+        pushd ..
+        if [ -d upstream -a -d patches ]; then
+          chmod -R +w upstream
+          for patch in patches/*.patch; do
+            echo "Applying $patch"
+            patch -p1 -d upstream <"$patch"
+          done
+        fi
+        popd
+      '';
     } // args);
 
   mkPythonPackage =
diff --git a/pkgs/tools/admin/pulumi-packages/default.nix b/pkgs/tools/admin/pulumi-packages/default.nix
index 9e232a1f45bf..f19ff6b3ad2d 100644
--- a/pkgs/tools/admin/pulumi-packages/default.nix
+++ b/pkgs/tools/admin/pulumi-packages/default.nix
@@ -4,6 +4,7 @@ let
   callPackage' = p: args: callPackage p (args // { inherit mkPulumiPackage; });
 in
 {
+  pulumi-aws = callPackage' ./pulumi-aws.nix { };
   pulumi-aws-native = callPackage' ./pulumi-aws-native.nix { };
   pulumi-azure-native = callPackage' ./pulumi-azure-native.nix { };
   pulumi-command = callPackage' ./pulumi-command.nix { };
diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-aws.nix b/pkgs/tools/admin/pulumi-packages/pulumi-aws.nix
new file mode 100644
index 000000000000..53c29bdd9d79
--- /dev/null
+++ b/pkgs/tools/admin/pulumi-packages/pulumi-aws.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  mkPulumiPackage,
+}:
+mkPulumiPackage rec {
+  owner = "pulumi";
+  repo = "pulumi-aws";
+  version = "6.55.0";
+  rev = "v${version}";
+  hash = "sha256-v/ERgq7ZipUZcJCgWpTn88ZusmzZ1EWYETm9dZRg6Io=";
+  vendorHash = "sha256-xNVkkhBnprJpzgt5S/1b1PAOAo1B/52OvCgvCSJ9+M0=";
+  fetchSubmodules = true;
+  cmdGen = "pulumi-tfgen-aws";
+  cmdRes = "pulumi-resource-aws";
+  extraLdflags = [
+    "-X=github.com/pulumi/${repo}/provider/v6/pkg/version.Version=v${version}"
+  ];
+  preBuild = ''
+    PULUMI_AWS_MINIMAL_SCHEMA=true VERSION=v${version} go generate cmd/${cmdRes}/main.go
+  '';
+  __darwinAllowLocalNetworking = true;
+  meta = with lib; {
+    description = "An Amazon Web Services (AWS) Pulumi resource package, providing multi-language access to AWS";
+    homepage = "https://github.com/pulumi/pulumi-aws";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ tie ];
+    mainProgram = "pulumi-resource-aws";
+  };
+}
