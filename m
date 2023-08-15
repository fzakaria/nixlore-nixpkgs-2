From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: add aws team
Date: Tue, 15 Aug 2023 20:14:54 +0000
Message-ID: <249385.patch.11df482e0b40@nixpkgs.nixlore.dev>
In-Reply-To: <249385@nixpkgs.nixlore.dev>
References: <249385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249385/commits/11df482e0b404dcd9ebb981bd38fa33592829f70
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                                 | 8 ++++++++
 nixos/maintainers/scripts/ec2/amazon-image.nix            | 1 +
 nixos/modules/services/misc/ssm-agent.nix                 | 2 ++
 nixos/modules/virtualisation/amazon-image.nix             | 2 ++
 nixos/modules/virtualisation/amazon-init.nix              | 1 +
 nixos/modules/virtualisation/amazon-options.nix           | 2 ++
 nixos/modules/virtualisation/ec2-data.nix                 | 2 ++
 nixos/modules/virtualisation/ecs-agent.nix                | 2 ++
 nixos/tests/amazon-init-shell.nix                         | 4 +++-
 pkgs/applications/editors/vscode/extensions/default.nix   | 6 +++---
 .../networking/cluster/eks-node-viewer/default.nix        | 2 +-
 .../applications/networking/cluster/ssm-agent/default.nix | 2 +-
 pkgs/applications/networking/localproxy/default.nix       | 2 +-
 .../networking/remote/nice-dcv-client/default.nix         | 2 +-
 .../version-management/git-remote-codecommit/default.nix  | 6 +++---
 .../version-management/git-secrets/default.nix            | 1 +
 pkgs/applications/virtualization/ecs-agent/default.nix    | 3 +--
 pkgs/development/java-modules/redshift_jdbc/default.nix   | 2 +-
 pkgs/development/libraries/aws-c-auth/default.nix         | 2 +-
 pkgs/development/libraries/aws-c-cal/default.nix          | 2 +-
 pkgs/development/libraries/aws-c-common/default.nix       | 2 +-
 pkgs/development/libraries/aws-c-compression/default.nix  | 2 +-
 pkgs/development/libraries/aws-c-event-stream/default.nix | 2 +-
 pkgs/development/libraries/aws-c-http/default.nix         | 2 +-
 pkgs/development/libraries/aws-c-io/default.nix           | 2 +-
 pkgs/development/libraries/aws-c-mqtt/default.nix         | 2 +-
 pkgs/development/libraries/aws-c-s3/default.nix           | 2 +-
 pkgs/development/libraries/aws-c-sdkutils/default.nix     | 2 +-
 pkgs/development/libraries/aws-checksums/default.nix      | 2 +-
 pkgs/development/libraries/aws-crt-cpp/default.nix        | 2 +-
 pkgs/development/libraries/aws-sdk-cpp/default.nix        | 2 +-
 pkgs/development/libraries/s2n-tls/default.nix            | 2 +-
 pkgs/development/python-modules/amazon-kclpy/default.nix  | 2 +-
 .../python-modules/aws-lambda-builders/default.nix        | 2 +-
 .../python-modules/aws-sam-translator/default.nix         | 2 +-
 .../python-modules/aws-secretsmanager-caching/default.nix | 2 +-
 pkgs/development/python-modules/aws-xray-sdk/default.nix  | 5 +++--
 pkgs/development/python-modules/awscrt/default.nix        | 2 +-
 .../python-modules/awsiotpythonsdk/default.nix            | 2 +-
 pkgs/development/python-modules/awslambdaric/default.nix  | 2 +-
 pkgs/development/python-modules/awswrangler/default.nix   | 2 +-
 pkgs/development/python-modules/cfn-flip/default.nix      | 2 +-
 pkgs/development/python-modules/cfn-lint/default.nix      | 2 +-
 pkgs/development/python-modules/chalice/default.nix       | 2 +-
 pkgs/development/python-modules/pyqldb/default.nix        | 2 +-
 .../python-modules/redshift-connector/default.nix         | 6 +++---
 pkgs/development/python-modules/sagemaker/default.nix     | 2 +-
 .../development/python-modules/serverlessrepo/default.nix | 2 +-
 .../python-modules/smdebug-rulesconfig/default.nix        | 2 +-
 pkgs/development/tools/amazon-qldb-shell/default.nix      | 2 +-
 pkgs/development/tools/aws-sam-cli/default.nix            | 2 +-
 pkgs/development/tools/database/dynein/default.nix        | 2 +-
 pkgs/development/tools/ec2-metadata-mock/default.nix      | 2 +-
 pkgs/development/tools/rain/default.nix                   | 2 +-
 pkgs/tools/admin/amazon-ec2-utils/default.nix             | 2 +-
 pkgs/tools/admin/amazon-ecr-credential-helper/default.nix | 2 +-
 .../aws-lambda-runtime-interface-emulator/default.nix     | 2 +-
 pkgs/tools/admin/awscli/default.nix                       | 2 +-
 pkgs/tools/admin/awscli2/default.nix                      | 2 +-
 pkgs/tools/admin/coldsnap/default.nix                     | 2 +-
 pkgs/tools/admin/copilot-cli/default.nix                  | 2 +-
 pkgs/tools/misc/flowgger/default.nix                      | 2 +-
 pkgs/tools/system/awstats/default.nix                     | 1 +
 pkgs/tools/virtualization/awsebcli/default.nix            | 3 ++-
 pkgs/tools/virtualization/ec2-ami-tools/default.nix       | 5 +++--
 .../virtualization/ec2instanceconnectcli/default.nix      | 2 +-
 66 files changed, 91 insertions(+), 65 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 01b29e32cb9d..606bb0bd0bbe 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -43,6 +43,14 @@ with lib.maintainers; {
     enableFeatureFreezePing = true;
   };
 
+  aws = {
+    members = [
+      anthonyroussel
+    ];
+    scope = "Maintain AWS packages and modules.";
+    shortName = "AWS";
+  };
+
   bazel = {
     members = [
       mboes
diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index d12339bca1f8..98c4973fd59e 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -7,6 +7,7 @@ let
   amiBootMode = if config.ec2.efi then "uefi" else "legacy-bios";
 
 in {
+  meta.maintainers = teams.aws.members;
 
   imports = [ ../../../modules/virtualisation/amazon-image.nix ];
 
diff --git a/nixos/modules/services/misc/ssm-agent.nix b/nixos/modules/services/misc/ssm-agent.nix
index d1f371c2bd61..6dddf664fe25 100644
--- a/nixos/modules/services/misc/ssm-agent.nix
+++ b/nixos/modules/services/misc/ssm-agent.nix
@@ -16,6 +16,8 @@ let
     esac
   '';
 in {
+  meta.maintainers = teams.aws.members;
+
   options.services.ssm-agent = {
     enable = mkEnableOption (lib.mdDoc "AWS SSM agent");
 
diff --git a/nixos/modules/virtualisation/amazon-image.nix b/nixos/modules/virtualisation/amazon-image.nix
index aa44f2642697..d000ed9b0d3f 100644
--- a/nixos/modules/virtualisation/amazon-image.nix
+++ b/nixos/modules/virtualisation/amazon-image.nix
@@ -13,6 +13,8 @@ let
 in
 
 {
+  meta.maintainers = teams.aws.members;
+
   imports = [
     ../profiles/headless.nix
     # Note: While we do use the headless profile, we also explicitly
diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index 8b98f2e32dd5..fbdd556325c3 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -55,6 +55,7 @@ let
     nixos-rebuild switch
   '';
 in {
+  meta.maintainers = teams.aws.members;
 
   options.virtualisation.amazon-init = {
     enable = mkOption {
diff --git a/nixos/modules/virtualisation/amazon-options.nix b/nixos/modules/virtualisation/amazon-options.nix
index 3ea4a6cf7818..de8495573ec8 100644
--- a/nixos/modules/virtualisation/amazon-options.nix
+++ b/nixos/modules/virtualisation/amazon-options.nix
@@ -2,6 +2,8 @@
 let
   inherit (lib) literalExpression types;
 in {
+  meta.maintainers = with lib.maintainers; teams.aws.members;
+
   options = {
     ec2 = {
       zfs = {
diff --git a/nixos/modules/virtualisation/ec2-data.nix b/nixos/modules/virtualisation/ec2-data.nix
index 0cc6d9938e22..d6d69c535daa 100644
--- a/nixos/modules/virtualisation/ec2-data.nix
+++ b/nixos/modules/virtualisation/ec2-data.nix
@@ -7,6 +7,8 @@
 with lib;
 
 {
+  meta.maintainers = teams.aws.members;
+
   imports = [
     (mkRemovedOptionModule [ "ec2" "metadata" ] "")
   ];
diff --git a/nixos/modules/virtualisation/ecs-agent.nix b/nixos/modules/virtualisation/ecs-agent.nix
index dd87df9a2780..8bdd3764f453 100644
--- a/nixos/modules/virtualisation/ecs-agent.nix
+++ b/nixos/modules/virtualisation/ecs-agent.nix
@@ -5,6 +5,8 @@ with lib;
 let
   cfg = config.services.ecs-agent;
 in {
+  meta.maintainers = teams.aws.members;
+
   options.services.ecs-agent = {
     enable = mkEnableOption (lib.mdDoc "Amazon ECS agent");
 
diff --git a/nixos/tests/amazon-init-shell.nix b/nixos/tests/amazon-init-shell.nix
index 3c040841b6d2..bf05eb6e9f70 100644
--- a/nixos/tests/amazon-init-shell.nix
+++ b/nixos/tests/amazon-init-shell.nix
@@ -15,9 +15,11 @@ with pkgs.lib;
 
 makeTest {
   name = "amazon-init";
+
   meta = with maintainers; {
-    maintainers = [ urbas ];
+    maintainers = teams.aws.members ++ [ urbas ];
   };
+
   nodes.machine = { ... }:
   {
     imports = [ ../modules/profiles/headless.nix ../modules/virtualisation/amazon-init.nix ];
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 6a4ee4ca3041..1a225b715e63 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2111,11 +2111,11 @@ let
             jq '.contributes.configuration.properties."cfnLint.path".default = "${cfn-lint}/bin/cfn-lint"' package.json | sponge package.json
           '';
 
-          meta = {
+          meta = with lib; {
             description = "CloudFormation Linter IDE integration, autocompletion, and documentation";
             homepage = "https://github.com/aws-cloudformation/cfn-lint-visual-studio-code";
-            license = lib.licenses.asl20;
-            maintainers = [ lib.maintainers.wolfangaukang ];
+            license = licenses.asl20;
+            maintainers = with maintainers; teams.aws.members ++ [ wolfangaukang ];
           };
         };
 
diff --git a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
index b4f9ce722e79..7d22d4858ecb 100644
--- a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
+++ b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
@@ -32,6 +32,6 @@ buildGoModule rec {
     homepage = "https://github.com/awslabs/eks-node-viewer";
     changelog = "https://github.com/awslabs/eks-node-viewer/releases/tag/${src.rev}";
     license = licenses.asl20;
-    maintainers = [ maintainers.ivankovnatsky ];
+    maintainers = with maintainers; teams.aws.members ++ [ ivankovnatsky ];
   };
 }
diff --git a/pkgs/applications/networking/cluster/ssm-agent/default.nix b/pkgs/applications/networking/cluster/ssm-agent/default.nix
index 5a0dc0d2d97e..36a39b061b9d 100644
--- a/pkgs/applications/networking/cluster/ssm-agent/default.nix
+++ b/pkgs/applications/networking/cluster/ssm-agent/default.nix
@@ -134,6 +134,6 @@ buildGoPackage rec {
     homepage = "https://github.com/aws/amazon-ssm-agent";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ copumpkin manveru ];
+    maintainers = with maintainers; teams.aws.members ++ [ copumpkin manveru ];
   };
 }
diff --git a/pkgs/applications/networking/localproxy/default.nix b/pkgs/applications/networking/localproxy/default.nix
index ed2817ed10a4..f3e6fea5b889 100644
--- a/pkgs/applications/networking/localproxy/default.nix
+++ b/pkgs/applications/networking/localproxy/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
       description = "AWS IoT Secure Tunneling Local Proxy Reference Implementation C++";
       homepage = "https://github.com/aws-samples/aws-iot-securetunneling-localproxy";
       license = licenses.asl20;
-      maintainers = with maintainers; [spalf];
+      maintainers = with maintainers; teams.aws.members ++ [ spalf ];
       platforms = platforms.unix;
     };
   })
diff --git a/pkgs/applications/networking/remote/nice-dcv-client/default.nix b/pkgs/applications/networking/remote/nice-dcv-client/default.nix
index 0722561cb6f3..9ba6553528c3 100644
--- a/pkgs/applications/networking/remote/nice-dcv-client/default.nix
+++ b/pkgs/applications/networking/remote/nice-dcv-client/default.nix
@@ -81,6 +81,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ rmcgibbo ];
+    maintainers = with maintainers; teams.aws.members ++ [ rmcgibbo ];
   };
 }
diff --git a/pkgs/applications/version-management/git-remote-codecommit/default.nix b/pkgs/applications/version-management/git-remote-codecommit/default.nix
index f2b47af2e382..a38754662b7a 100644
--- a/pkgs/applications/version-management/git-remote-codecommit/default.nix
+++ b/pkgs/applications/version-management/git-remote-codecommit/default.nix
@@ -29,11 +29,11 @@ buildPythonApplication rec {
     pytest
   '';
 
-  meta = {
+  meta = with lib; {
     description =
       "Git remote prefix to simplify pushing to and pulling from CodeCommit";
-    maintainers = [ lib.maintainers.zaninime ];
+    maintainers = with maintainers; teams.aws.members ++ [ zaninime ];
     homepage = "https://github.com/awslabs/git-remote-codecommit";
-    license = lib.licenses.asl20;
+    license = licenses.asl20;
   };
 }
diff --git a/pkgs/applications/version-management/git-secrets/default.nix b/pkgs/applications/version-management/git-secrets/default.nix
index 154a4048e0a7..171b90cb5575 100644
--- a/pkgs/applications/version-management/git-secrets/default.nix
+++ b/pkgs/applications/version-management/git-secrets/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     description = "Prevents you from committing secrets and credentials into git repositories";
     homepage = "https://github.com/awslabs/git-secrets";
     license = licenses.asl20;
+    maintainers = with maintainers; teams.aws.members;
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/applications/virtualization/ecs-agent/default.nix b/pkgs/applications/virtualization/ecs-agent/default.nix
index 284c03970761..dea0c6910c27 100644
--- a/pkgs/applications/virtualization/ecs-agent/default.nix
+++ b/pkgs/applications/virtualization/ecs-agent/default.nix
@@ -25,8 +25,7 @@ buildGoModule rec {
     changelog = "https://github.com/aws/amazon-ecs-agent/raw/v${version}/CHANGELOG.md";
     license = licenses.asl20;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ copumpkin ];
+    maintainers = with maintainers; teams.aws.members ++ [ copumpkin ];
     mainProgram = "agent";
   };
 }
-
diff --git a/pkgs/development/java-modules/redshift_jdbc/default.nix b/pkgs/development/java-modules/redshift_jdbc/default.nix
index ab15b136e14c..3400e76dba15 100644
--- a/pkgs/development/java-modules/redshift_jdbc/default.nix
+++ b/pkgs/development/java-modules/redshift_jdbc/default.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
       "JDBC 4.2 driver for Amazon Redshift allowing Java programs to connect to a Redshift database";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ sir4ur0n ];
+    maintainers = with maintainers; teams.aws.members ++ [ sir4ur0n ];
   };
 }
diff --git a/pkgs/development/libraries/aws-c-auth/default.nix b/pkgs/development/libraries/aws-c-auth/default.nix
index 7a57315a5f4d..b12970435e67 100644
--- a/pkgs/development/libraries/aws-c-auth/default.nix
+++ b/pkgs/development/libraries/aws-c-auth/default.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-auth";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ r-burns ];
+    maintainers = with maintainers; teams.aws.members ++ [ r-burns ];
   };
 }
diff --git a/pkgs/development/libraries/aws-c-cal/default.nix b/pkgs/development/libraries/aws-c-cal/default.nix
index a76ee7ab003c..f83bcf7f5c77 100644
--- a/pkgs/development/libraries/aws-c-cal/default.nix
+++ b/pkgs/development/libraries/aws-c-cal/default.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-cal";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = with maintainers; teams.aws.members ++ [ orivej ];
   };
 }
diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
index 1df8bef5be12..a5099ad86a38 100644
--- a/pkgs/development/libraries/aws-c-common/default.nix
+++ b/pkgs/development/libraries/aws-c-common/default.nix
@@ -52,6 +52,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-common";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej eelco r-burns ];
+    maintainers = with maintainers; teams.aws.members ++ [ orivej eelco r-burns ];
   };
 }
diff --git a/pkgs/development/libraries/aws-c-compression/default.nix b/pkgs/development/libraries/aws-c-compression/default.nix
index cc486bc3e6d7..b24416239cc0 100644
--- a/pkgs/development/libraries/aws-c-compression/default.nix
+++ b/pkgs/development/libraries/aws-c-compression/default.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-compression";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ r-burns ];
+    maintainers = with maintainers; teams.aws.members ++ [ r-burns ];
   };
 }
diff --git a/pkgs/development/libraries/aws-c-event-stream/default.nix b/pkgs/development/libraries/aws-c-event-stream/default.nix
index 6b3c8af43f50..3307bb51dba0 100644
--- a/pkgs/development/libraries/aws-c-event-stream/default.nix
+++ b/pkgs/development/libraries/aws-c-event-stream/default.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-event-stream";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej eelco ];
+    maintainers = with maintainers; teams.aws.members ++ [ orivej eelco ];
   };
 }
diff --git a/pkgs/development/libraries/aws-c-http/default.nix b/pkgs/development/libraries/aws-c-http/default.nix
index 045f5f97a806..057cd3efed31 100644
--- a/pkgs/development/libraries/aws-c-http/default.nix
+++ b/pkgs/development/libraries/aws-c-http/default.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-http";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ r-burns ];
+    maintainers = with maintainers; teams.aws.members ++ [ r-burns ];
   };
 }
diff --git a/pkgs/development/libraries/aws-c-io/default.nix b/pkgs/development/libraries/aws-c-io/default.nix
index e1eb1939c212..9c26fca7528b 100644
--- a/pkgs/development/libraries/aws-c-io/default.nix
+++ b/pkgs/development/libraries/aws-c-io/default.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-io";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = with maintainers; teams.aws.members ++ [ orivej ];
   };
 }
diff --git a/pkgs/development/libraries/aws-c-mqtt/default.nix b/pkgs/development/libraries/aws-c-mqtt/default.nix
index 082887ee3a3d..12e055a88a3b 100644
--- a/pkgs/development/libraries/aws-c-mqtt/default.nix
+++ b/pkgs/development/libraries/aws-c-mqtt/default.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-mqtt";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ r-burns ];
+    maintainers = with maintainers; teams.aws.members ++ [ r-burns ];
   };
 }
diff --git a/pkgs/development/libraries/aws-c-s3/default.nix b/pkgs/development/libraries/aws-c-s3/default.nix
index ca07b930109e..35dd7fec9b1a 100644
--- a/pkgs/development/libraries/aws-c-s3/default.nix
+++ b/pkgs/development/libraries/aws-c-s3/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     description = "C99 library implementation for communicating with the S3 service";
     homepage = "https://github.com/awslabs/aws-c-s3";
     license = licenses.asl20;
-    maintainers = with maintainers; [ r-burns ];
+    maintainers = with maintainers; teams.aws.members ++ [ r-burns ];
     mainProgram = "s3";
     platforms = platforms.unix;
   };
diff --git a/pkgs/development/libraries/aws-c-sdkutils/default.nix b/pkgs/development/libraries/aws-c-sdkutils/default.nix
index df43976e6cf0..6d7385c74a2c 100644
--- a/pkgs/development/libraries/aws-c-sdkutils/default.nix
+++ b/pkgs/development/libraries/aws-c-sdkutils/default.nix
@@ -39,6 +39,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-sdkutils";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ r-burns ];
+    maintainers = with maintainers; teams.aws.members ++ [ r-burns ];
   };
 }
diff --git a/pkgs/development/libraries/aws-checksums/default.nix b/pkgs/development/libraries/aws-checksums/default.nix
index 722c77f32de6..f280e9d2ebc0 100644
--- a/pkgs/development/libraries/aws-checksums/default.nix
+++ b/pkgs/development/libraries/aws-checksums/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-checksums";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej eelco ];
+    maintainers = with maintainers; teams.aws.members ++ [ orivej eelco ];
   };
 }
diff --git a/pkgs/development/libraries/aws-crt-cpp/default.nix b/pkgs/development/libraries/aws-crt-cpp/default.nix
index 0f44dab59db4..014e8427a4c6 100644
--- a/pkgs/development/libraries/aws-crt-cpp/default.nix
+++ b/pkgs/development/libraries/aws-crt-cpp/default.nix
@@ -75,6 +75,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-crt-cpp";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ r-burns ];
+    maintainers = with maintainers; teams.aws.members ++ [ r-burns ];
   };
 }
diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
index 8fdb63f165e8..53313a27a776 100644
--- a/pkgs/development/libraries/aws-sdk-cpp/default.nix
+++ b/pkgs/development/libraries/aws-sdk-cpp/default.nix
@@ -114,7 +114,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/aws/aws-sdk-cpp";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ eelco orivej ];
+    maintainers = with maintainers; teams.aws.members ++ [ eelco orivej ];
     # building ec2 runs out of memory: cc1plus: out of memory allocating 33554372 bytes after a total of 74424320 bytes
     broken = stdenv.buildPlatform.is32bit && ((builtins.elem "ec2" apis) || (builtins.elem "*" apis));
   };
diff --git a/pkgs/development/libraries/s2n-tls/default.nix b/pkgs/development/libraries/s2n-tls/default.nix
index 678aac37e898..f4d75a687f26 100644
--- a/pkgs/development/libraries/s2n-tls/default.nix
+++ b/pkgs/development/libraries/s2n-tls/default.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/aws/s2n-tls";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = with maintainers; teams.aws.members ++ [ orivej ];
   };
 }
diff --git a/pkgs/development/python-modules/amazon-kclpy/default.nix b/pkgs/development/python-modules/amazon-kclpy/default.nix
index 623ab60ed63a..a1eec219cdbb 100644
--- a/pkgs/development/python-modules/amazon-kclpy/default.nix
+++ b/pkgs/development/python-modules/amazon-kclpy/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "Amazon Kinesis Client Library for Python";
     homepage = "https://github.com/awslabs/amazon-kinesis-client-python";
     license = licenses.amazonsl;
-    maintainers = with maintainers; [ psyanticy ];
+    maintainers = with maintainers; teams.aws.members ++ [ psyanticy ];
   };
 }
diff --git a/pkgs/development/python-modules/aws-lambda-builders/default.nix b/pkgs/development/python-modules/aws-lambda-builders/default.nix
index 85a668a2c22e..7eb9a4f9a585 100644
--- a/pkgs/development/python-modules/aws-lambda-builders/default.nix
+++ b/pkgs/development/python-modules/aws-lambda-builders/default.nix
@@ -75,6 +75,6 @@ buildPythonPackage rec {
       AWS Lambda functions for several runtimes & frameworks.
     '';
     license = licenses.asl20;
-    maintainers = with maintainers; [ dhkl ];
+    maintainers = with maintainers; teams.aws.members ++ [ dhkl ];
   };
 }
diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index f5af4ac77973..9fa4076e661b 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -62,6 +62,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/awslabs/serverless-application-model";
     changelog = "https://github.com/aws/serverless-application-model/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; teams.aws.members;
   };
 }
diff --git a/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix b/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix
index 7e54c030bf1e..b3121d803f95 100644
--- a/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix
+++ b/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix
@@ -60,6 +60,6 @@ buildPythonPackage rec {
       The AWS Secrets Manager Python caching client enables in-process caching of secrets for Python applications.
     '';
     license = licenses.asl20;
-    maintainers = with maintainers; [ tomaskala ];
+    maintainers = with maintainers; teams.aws.members ++ [ tomaskala ];
   };
 }
diff --git a/pkgs/development/python-modules/aws-xray-sdk/default.nix b/pkgs/development/python-modules/aws-xray-sdk/default.nix
index 3be1c09b5fbe..0a9c95b6a596 100644
--- a/pkgs/development/python-modules/aws-xray-sdk/default.nix
+++ b/pkgs/development/python-modules/aws-xray-sdk/default.nix
@@ -25,10 +25,11 @@ buildPythonPackage rec {
     importlib-metadata
   ];
 
-  meta = {
+  meta = with lib; {
     description = "AWS X-Ray SDK for the Python programming language";
-    license = lib.licenses.asl20;
+    license = licenses.asl20;
     homepage = "https://github.com/aws/aws-xray-sdk-python";
+    maintainers = with maintainers; teams.aws.members ++ [ davegallant ];
   };
 
   doCheck = false;
diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
index dc9ddfeceb70..8de9e0b139a0 100644
--- a/pkgs/development/python-modules/awscrt/default.nix
+++ b/pkgs/development/python-modules/awscrt/default.nix
@@ -56,6 +56,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/awslabs/aws-crt-python/releases/tag/v${version}";
     description = "Python bindings for the AWS Common Runtime";
     license = licenses.asl20;
-    maintainers = with maintainers; [ davegallant ];
+    maintainers = with maintainers; teams.aws.members ++ [ davegallant ];
   };
 }
diff --git a/pkgs/development/python-modules/awsiotpythonsdk/default.nix b/pkgs/development/python-modules/awsiotpythonsdk/default.nix
index 5907b74ba220..fa9bea58cd4c 100644
--- a/pkgs/development/python-modules/awsiotpythonsdk/default.nix
+++ b/pkgs/development/python-modules/awsiotpythonsdk/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "Python SDK for connecting to AWS IoT";
     homepage = "https://github.com/aws/aws-iot-device-sdk-python";
     license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ fab ];
+    maintainers = with maintainers; teams.aws.members ++ [ fab ];
   };
 }
diff --git a/pkgs/development/python-modules/awslambdaric/default.nix b/pkgs/development/python-modules/awslambdaric/default.nix
index d79b3448f212..052d977cd673 100644
--- a/pkgs/development/python-modules/awslambdaric/default.nix
+++ b/pkgs/development/python-modules/awslambdaric/default.nix
@@ -61,7 +61,7 @@ buildPythonPackage rec {
     description = "AWS Lambda Runtime Interface Client for Python";
     homepage = "https://github.com/aws/aws-lambda-python-runtime-interface-client";
     license = licenses.asl20;
-    maintainers = with maintainers; [ austinbutler ];
+    maintainers = with maintainers; teams.aws.members ++ [ austinbutler ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/awswrangler/default.nix b/pkgs/development/python-modules/awswrangler/default.nix
index 806016afbffc..bfd8ce9dc960 100644
--- a/pkgs/development/python-modules/awswrangler/default.nix
+++ b/pkgs/development/python-modules/awswrangler/default.nix
@@ -83,6 +83,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/aws/aws-sdk-pandas";
     changelog = "https://github.com/aws/aws-sdk-pandas/releases/tag/${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ mcwitt ];
+    maintainers = with maintainers; teams.aws.members ++ [ mcwitt ];
   };
 }
diff --git a/pkgs/development/python-modules/cfn-flip/default.nix b/pkgs/development/python-modules/cfn-flip/default.nix
index d1fa5de4793d..3219fb6f9553 100644
--- a/pkgs/development/python-modules/cfn-flip/default.nix
+++ b/pkgs/development/python-modules/cfn-flip/default.nix
@@ -50,6 +50,6 @@ buildPythonPackage rec {
     description = "Tool for converting AWS CloudFormation templates between JSON and YAML formats";
     homepage = "https://github.com/awslabs/aws-cfn-template-flip";
     license = licenses.asl20;
-    maintainers = with maintainers; [ kamadorueda psyanticy ];
+    maintainers = with maintainers; teams.aws.members ++ [ kamadorueda psyanticy ];
   };
 }
diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index ed5377d9783a..f7d2d92907b5 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -85,6 +85,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/aws-cloudformation/cfn-python-lint";
     changelog = "https://github.com/aws-cloudformation/cfn-lint/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; teams.aws.members;
   };
 }
diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
index 915e40544a82..eab687efd6dd 100644
--- a/pkgs/development/python-modules/chalice/default.nix
+++ b/pkgs/development/python-modules/chalice/default.nix
@@ -105,6 +105,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/aws/chalice";
     changelog = "https://github.com/aws/chalice/blob/${version}/CHANGELOG.rst";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; teams.aws.members;
   };
 }
diff --git a/pkgs/development/python-modules/pyqldb/default.nix b/pkgs/development/python-modules/pyqldb/default.nix
index 5d072364ea3c..d5ecc5ab984e 100644
--- a/pkgs/development/python-modules/pyqldb/default.nix
+++ b/pkgs/development/python-modules/pyqldb/default.nix
@@ -27,6 +27,6 @@ buildPythonPackage rec {
     description = "Python driver for Amazon QLDB";
     homepage = "https://github.com/awslabs/amazon-qldb-driver-python";
     license = licenses.asl20;
-    maintainers = [ maintainers.terlar ];
+    maintainers = with maintainers; teams.aws.members ++ [ terlar ];
   };
 }
diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
index 1c739ebb0780..632fc53bf5d4 100644
--- a/pkgs/development/python-modules/redshift-connector/default.nix
+++ b/pkgs/development/python-modules/redshift-connector/default.nix
@@ -52,11 +52,11 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true; # required for tests
 
-  meta = {
+  meta = with lib; {
     description = "Redshift interface library";
     homepage = "https://github.com/aws/amazon-redshift-python-driver";
     changelog = "https://github.com/aws/amazon-redshift-python-driver/releases/tag/v${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mcwitt ];
+    license = licenses.asl20;
+    maintainers = with maintainers; teams.aws.members ++ [ mcwitt ];
   };
 }
diff --git a/pkgs/development/python-modules/sagemaker/default.nix b/pkgs/development/python-modules/sagemaker/default.nix
index 39e1aa5154d8..8c5e427fd3f0 100644
--- a/pkgs/development/python-modules/sagemaker/default.nix
+++ b/pkgs/development/python-modules/sagemaker/default.nix
@@ -83,6 +83,6 @@ buildPythonPackage rec {
     description = "Library for training and deploying machine learning models on Amazon SageMaker";
     homepage = "https://github.com/aws/sagemaker-python-sdk/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ nequissimus ];
+    maintainers = with maintainers; teams.aws.members ++ [ nequissimus ];
   };
 }
diff --git a/pkgs/development/python-modules/serverlessrepo/default.nix b/pkgs/development/python-modules/serverlessrepo/default.nix
index 68ebeca52069..f9ecdf729052 100644
--- a/pkgs/development/python-modules/serverlessrepo/default.nix
+++ b/pkgs/development/python-modules/serverlessrepo/default.nix
@@ -54,6 +54,6 @@ buildPythonPackage rec {
       AWS Serverless Application Repository.
     '';
     license = licenses.asl20;
-    maintainers = with maintainers; [ dhkl ];
+    maintainers = with maintainers; teams.aws.members ++ [ dhkl ];
   };
 }
diff --git a/pkgs/development/python-modules/smdebug-rulesconfig/default.nix b/pkgs/development/python-modules/smdebug-rulesconfig/default.nix
index 864a395cc88c..5fe357341a6b 100644
--- a/pkgs/development/python-modules/smdebug-rulesconfig/default.nix
+++ b/pkgs/development/python-modules/smdebug-rulesconfig/default.nix
@@ -18,6 +18,6 @@ buildPythonPackage rec {
     description = "These builtin rules are available in Amazon SageMaker";
     homepage = "https://github.com/awslabs/sagemaker-debugger-rulesconfig";
     license = licenses.asl20;
-    maintainers = with maintainers; [ nequissimus ];
+    maintainers = with maintainers; teams.aws.members ++ [ nequissimus ];
   };
 }
diff --git a/pkgs/development/tools/amazon-qldb-shell/default.nix b/pkgs/development/tools/amazon-qldb-shell/default.nix
index 351a8bf5fabc..825201ea1b94 100644
--- a/pkgs/development/tools/amazon-qldb-shell/default.nix
+++ b/pkgs/development/tools/amazon-qldb-shell/default.nix
@@ -36,7 +36,7 @@ let
       description = "An interface to send PartiQL statements to Amazon Quantum Ledger Database (QLDB)";
       homepage = "https://github.com/awslabs/amazon-qldb-shell";
       license = licenses.asl20;
-      maintainers = [ maintainers.terlar ];
+      maintainers = with maintainers; teams.aws.members ++ [ terlar ];
       mainProgram = "qldb";
     };
   };
diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 311e44051d62..a4a58586c1e4 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -62,6 +62,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/awslabs/aws-sam-cli";
     changelog = "https://github.com/aws/aws-sam-cli/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ lo1tuma ];
+    maintainers = with maintainers; teams.aws.members ++ [ lo1tuma ];
   };
 }
diff --git a/pkgs/development/tools/database/dynein/default.nix b/pkgs/development/tools/database/dynein/default.nix
index af88654101c2..3f9ff6ea534c 100644
--- a/pkgs/development/tools/database/dynein/default.nix
+++ b/pkgs/development/tools/database/dynein/default.nix
@@ -43,6 +43,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/awslabs/dynein";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ pimeys ];
+    maintainers = with maintainers; teams.aws.members ++ [ pimeys ];
   };
 }
diff --git a/pkgs/development/tools/ec2-metadata-mock/default.nix b/pkgs/development/tools/ec2-metadata-mock/default.nix
index 7fd87e839be5..2f7d6ced6e9e 100644
--- a/pkgs/development/tools/ec2-metadata-mock/default.nix
+++ b/pkgs/development/tools/ec2-metadata-mock/default.nix
@@ -21,6 +21,6 @@ buildGoModule rec {
     description = "Amazon EC2 Metadata Mock";
     homepage = "https://github.com/aws/amazon-ec2-metadata-mock";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ymatsiuk ];
+    maintainers = with maintainers; teams.aws.members ++ [ ymatsiuk ];
   };
 }
diff --git a/pkgs/development/tools/rain/default.nix b/pkgs/development/tools/rain/default.nix
index 225467fb8778..86c419ab12bf 100644
--- a/pkgs/development/tools/rain/default.nix
+++ b/pkgs/development/tools/rain/default.nix
@@ -32,6 +32,6 @@ buildGoModule rec {
     description = "A development workflow tool for working with AWS CloudFormation";
     homepage = "https://github.com/aws-cloudformation/rain";
     license = licenses.asl20;
-    maintainers = with maintainers; [ jiegec ];
+    maintainers = with maintainers; teams.aws.members ++ [ jiegec ];
   };
 }
diff --git a/pkgs/tools/admin/amazon-ec2-utils/default.nix b/pkgs/tools/admin/amazon-ec2-utils/default.nix
index ed472b2a930e..52fb5c14c236 100644
--- a/pkgs/tools/admin/amazon-ec2-utils/default.nix
+++ b/pkgs/tools/admin/amazon-ec2-utils/default.nix
@@ -73,6 +73,6 @@ stdenv.mkDerivation rec {
     description = "Contains a set of utilities and settings for Linux deployments in EC2";
     homepage = "https://github.com/amazonlinux/amazon-ec2-utils";
     license = licenses.mit;
-    maintainers = with maintainers; [ ketzacoatl thefloweringash anthonyroussel ];
+    maintainers = with maintainers; teams.aws.members ++ [ ketzacoatl thefloweringash ];
   };
 }
diff --git a/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix b/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix
index e541d75c3739..88d639e0ebaf 100644
--- a/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix
+++ b/pkgs/tools/admin/amazon-ecr-credential-helper/default.nix
@@ -30,7 +30,7 @@ buildGoModule rec {
     description = "The Amazon ECR Docker Credential Helper is a credential helper for the Docker daemon that makes it easier to use Amazon Elastic Container Registry";
     homepage = "https://github.com/awslabs/amazon-ecr-credential-helper";
     license = licenses.asl20;
-    maintainers = with maintainers; [ kalbasit ];
+    maintainers = with maintainers; teams.aws.members ++ [ kalbasit ];
     mainProgram = "docker-credential-ecr-login";
   };
 }
diff --git a/pkgs/tools/admin/aws-lambda-runtime-interface-emulator/default.nix b/pkgs/tools/admin/aws-lambda-runtime-interface-emulator/default.nix
index 79873296237c..c7b663c7b3c9 100644
--- a/pkgs/tools/admin/aws-lambda-runtime-interface-emulator/default.nix
+++ b/pkgs/tools/admin/aws-lambda-runtime-interface-emulator/default.nix
@@ -20,6 +20,6 @@ buildGoModule rec {
     description = "To locally test their Lambda function packaged as a container image.";
     homepage = "https://github.com/aws/aws-lambda-runtime-interface-emulator";
     license = licenses.asl20;
-    maintainers = with maintainers; [ teto ];
+    maintainers = with maintainers; teams.aws.members ++ [ teto ];
   };
 }
diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index e65cac675dbd..0181680b1cc0 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -65,6 +65,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Unified tool to manage your AWS services";
     license = licenses.asl20;
     mainProgram = "aws";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; teams.aws.members;
   };
 }
diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index ee3d19be604c..adc3c41ef2ce 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -130,7 +130,7 @@ with py.pkgs; buildPythonApplication rec {
     homepage = "https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html";
     changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
     license = licenses.asl20;
-    maintainers = with maintainers; [ bhipple davegallant bryanasdev000 devusb anthonyroussel ];
+    maintainers = with maintainers; teams.aws.members ++ [ bhipple davegallant bryanasdev000 devusb ];
     mainProgram = "aws";
   };
 }
diff --git a/pkgs/tools/admin/coldsnap/default.nix b/pkgs/tools/admin/coldsnap/default.nix
index 417bbd14c139..4dace7f00f6e 100644
--- a/pkgs/tools/admin/coldsnap/default.nix
+++ b/pkgs/tools/admin/coldsnap/default.nix
@@ -27,6 +27,6 @@ rustPlatform.buildRustPackage rec {
     description = "A command line interface for Amazon EBS snapshots";
     changelog = "https://github.com/awslabs/coldsnap/blob/${src.rev}/CHANGELOG.md";
     license = licenses.asl20;
-    maintainers = teams.determinatesystems.members;
+    maintainers = teams.determinatesystems.members ++ teams.aws.members;
   };
 }
diff --git a/pkgs/tools/admin/copilot-cli/default.nix b/pkgs/tools/admin/copilot-cli/default.nix
index 7c56d6952b98..8d9197046592 100644
--- a/pkgs/tools/admin/copilot-cli/default.nix
+++ b/pkgs/tools/admin/copilot-cli/default.nix
@@ -42,6 +42,6 @@ buildGoModule rec {
     homepage = "https://github.com/aws/copilot-cli";
     changelog = "https://github.com/aws/copilot-cli/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ jiegec ];
+    maintainers = with maintainers; teams.aws.members ++ [ jiegec ];
   };
 }
diff --git a/pkgs/tools/misc/flowgger/default.nix b/pkgs/tools/misc/flowgger/default.nix
index 44908d67bb9e..a2e7d9ec38cd 100644
--- a/pkgs/tools/misc/flowgger/default.nix
+++ b/pkgs/tools/misc/flowgger/default.nix
@@ -37,6 +37,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/awslabs/flowgger";
     description = "A fast, simple and lightweight data collector written in Rust";
     license = licenses.bsd2;
-    maintainers = with maintainers; [];
+    maintainers = with maintainers; teams.aws.members;
   };
 }
diff --git a/pkgs/tools/system/awstats/default.nix b/pkgs/tools/system/awstats/default.nix
index 21b76adf3e59..c056cf5df295 100644
--- a/pkgs/tools/system/awstats/default.nix
+++ b/pkgs/tools/system/awstats/default.nix
@@ -62,6 +62,7 @@ perlPackages.buildPerlPackage rec {
     description = "Real-time logfile analyzer to get advanced statistics";
     homepage = "https://awstats.org";
     license = licenses.gpl3Plus;
+    maintainers = with maintainers; teams.aws.members;
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
index 64d5022c2de8..1f40b5d3c7ea 100644
--- a/pkgs/tools/virtualization/awsebcli/default.nix
+++ b/pkgs/tools/virtualization/awsebcli/default.nix
@@ -99,7 +99,8 @@ with localPython.pkgs; buildPythonApplication rec {
     homepage = "https://aws.amazon.com/elasticbeanstalk/";
     description = "A command line interface for Elastic Beanstalk";
     changelog = "https://github.com/aws/aws-elastic-beanstalk-cli/blob/${version}/CHANGES.rst";
-    maintainers = with maintainers; [ eqyiel kirillrdy ];
+    maintainers = with maintainers; teams.aws.members ++ [ eqyiel kirillrdy ];
+
     license = licenses.asl20;
   };
 }
diff --git a/pkgs/tools/virtualization/ec2-ami-tools/default.nix b/pkgs/tools/virtualization/ec2-ami-tools/default.nix
index 8e6d7b06d170..43aceaab8de6 100644
--- a/pkgs/tools/virtualization/ec2-ami-tools/default.nix
+++ b/pkgs/tools/virtualization/ec2-ami-tools/default.nix
@@ -35,10 +35,11 @@ stdenv.mkDerivation rec {
       sed -i 's|/bin/bash|${stdenv.shell}|' $out/lib/ec2/platform/base/pipeline.rb
     '';  # */
 
-  meta = {
+  meta = with lib; {
     homepage = "https://aws.amazon.com/developertools/Amazon-EC2/368";
     description = "Command-line tools to create and manage Amazon EC2 virtual machine images";
-    license = lib.licenses.amazonsl;
+    license = licenses.amazonsl;
+    maintainers = with maintainers; teams.aws.members;
   };
 
 }
diff --git a/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix b/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix
index 27830f9645ca..915f3eb8ad1d 100644
--- a/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix
+++ b/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix
@@ -20,6 +20,6 @@ buildPythonPackage rec {
     description = "Command Line Interface for AWS EC2 Instance Connect";
     homepage = "https://github.com/aws/aws-ec2-instance-connect-cli";
     license = licenses.asl20;
-    maintainers = with maintainers; [ yurrriq ];
+    maintainers = with maintainers; teams.aws.members ++ [ yurrriq ];
   };
 }
