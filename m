From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-ec2-utils: Merge with / replace ec2-utils
Date: Wed, 27 Jan 2021 12:56:02 +0000
Message-ID: <110930.patch.f39ef5d5d084@nixpkgs.nixlore.dev>
In-Reply-To: <110930@nixpkgs.nixlore.dev>
References: <110930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110930/commits/f39ef5d5d084334e8cb41926164875fcc91547fe
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #108804 `aws-ec2-utils` was packaged, not noticing that a much
older version of the same project was already packaged in nixpkgs
before as `ec2-utils`.

This commit merges the two:

* Amazon recently published the full source repo on GitHub and
  renamed the project (see `amazon-ec2-utils.spec` changelog):
  > Rename the project to amazon-ec2-utils
* The old one was extracted from a RPM, the new one is built from source.
* The new one is the more recent version 1.3.
* In the new one we hadn't installed udev rules yet; in the old we did.
  The merged version has both.
* Maintainers merged.
* `installCheck` added to test execution.
* Alias added for the old name.
---
 pkgs/tools/admin/amazon-ec2-utils/default.nix | 53 --------------
 .../amazon-ec2-utils/default.nix              | 69 +++++++++++++++++++
 .../virtualization/ec2-utils/default.nix      | 47 -------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 +-
 5 files changed, 71 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/tools/admin/amazon-ec2-utils/default.nix
 create mode 100644 pkgs/tools/virtualization/amazon-ec2-utils/default.nix
 delete mode 100644 pkgs/tools/virtualization/ec2-utils/default.nix

diff --git a/pkgs/tools/admin/amazon-ec2-utils/default.nix b/pkgs/tools/admin/amazon-ec2-utils/default.nix
deleted file mode 100644
index 2dc91f037a98..000000000000
--- a/pkgs/tools/admin/amazon-ec2-utils/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, curl
-, python3
-}:
-stdenv.mkDerivation rec {
-  pname = "amazon-ec2-utils";
-  version = "1.3";
-
-  src = fetchFromGitHub {
-    owner = "aws";
-    repo = "amazon-ec2-utils";
-    rev = version;
-    hash = "sha256:04dpxaaca144a74r6d93q4lp0d5l32v07rldj7v2v1c6s9nsf4mv";
-  };
-
-  buildInputs = [
-    python3
-  ];
-
-  propagatedBuildInputs = [
-    curl
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin/
-
-    cp ebsnvme-id $out/bin/
-    cp ec2-metadata $out/bin/
-    cp ec2udev-vbd $out/bin/
-    cp ec2udev-vcpu $out/bin/
-
-    chmod +x $out/bin/*
-  '';
-
-  doInstallCheck = true;
-
-  # We cannot run
-  #     ec2-metadata --help
-  # because it actually checks EC2 metadata even if --help is given
-  # so it won't work in the test sandbox.
-  installCheckPhase = ''
-    $out/bin/ebsnvme-id --help
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/aws/amazon-ec2-utils";
-    description = "Contains a set of utilities and settings for Linux deployments in EC2";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ketzacoatl ];
-  };
-}
diff --git a/pkgs/tools/virtualization/amazon-ec2-utils/default.nix b/pkgs/tools/virtualization/amazon-ec2-utils/default.nix
new file mode 100644
index 000000000000..70bc37579dd6
--- /dev/null
+++ b/pkgs/tools/virtualization/amazon-ec2-utils/default.nix
@@ -0,0 +1,69 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, curl
+, python3
+}:
+stdenv.mkDerivation rec {
+  pname = "amazon-ec2-utils";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "amazon-ec2-utils";
+    rev = version;
+    hash = "sha256:04dpxaaca144a74r6d93q4lp0d5l32v07rldj7v2v1c6s9nsf4mv";
+  };
+
+  buildInputs = [
+    python3
+  ];
+
+  propagatedBuildInputs = [
+    curl
+  ];
+
+  # The target installation directories are taken from `amazon-ec2-utils.spec`
+  # of the source.
+  installPhase = ''
+    install -Dm755 ec2-metadata --target-directory $out/bin/
+
+    install -Dm755 --target-directory $out/sbin/ ebsnvme-id
+    install -Dm755 --target-directory $out/sbin/ ec2udev-vbd
+    install -Dm755 --target-directory $out/sbin/ ec2udev-vcpu
+
+    install -Dm755 --target-directory $out/lib/udev/ ec2nvme-nsid
+
+    install -Dm644 --target-directory $out/etc/udev/rules.d/ 51-ec2-hvm-devices.rules
+    install -Dm645 --target-directory $out/etc/udev/rules.d/ 52-ec2-vcpu.rules
+    install -Dm644 --target-directory $out/etc/udev/rules.d/ 60-cdrom_id.rules
+    install -Dm644 --target-directory $out/etc/udev/rules.d/ 70-ec2-nvme-devices.rules
+  '';
+
+  postFixup = ''
+    for i in $out/etc/udev/rules.d/*.rules; do
+      substituteInPlace "$i" \
+        --replace '/sbin' "$out/bin"
+    done
+
+    substituteInPlace "$out/etc/udev/rules.d/70-ec2-nvme-devices.rules" \
+      --replace 'ec2nvme-nsid' "$out/lib/udev/ec2nvme-nsid"
+  '';
+
+  doInstallCheck = true;
+
+  # We cannot run
+  #     ec2-metadata --help
+  # because it actually checks EC2 metadata even if --help is given
+  # so it won't work in the test sandbox.
+  installCheckPhase = ''
+    $out/bin/ebsnvme-id --help
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/aws/amazon-ec2-utils";
+    description = "Contains a set of utilities and settings for Linux deployments in EC2";
+    license = licenses.mit;
+    maintainers = with maintainers; [ thefloweringash ketzacoatl ];
+  };
+}
diff --git a/pkgs/tools/virtualization/ec2-utils/default.nix b/pkgs/tools/virtualization/ec2-utils/default.nix
deleted file mode 100644
index 1605bcfa43b6..000000000000
--- a/pkgs/tools/virtualization/ec2-utils/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ stdenv, lib, rpmextract, fetchurl, python2, tree }:
-
-stdenv.mkDerivation {
-  name = "ec2-utils";
-  version = "0.5.1";
-
-  # The url can be determined by booting an "Amazon Linux 2" and running:
-  # > yumdownloader --urls ec2-utils
-  src = fetchurl {
-    url = "http://amazonlinux.ap-northeast-1.amazonaws.com/blobstore/a3b4d2c35c2300518fe10381a05b3bd7936ff5cdd3d351143a11bf84073d9e00/ec2-utils-0.5-1.amzn2.0.1.noarch.rpm";
-    sha256 = "004y7l3q9gqi78a53lykrpsnz4yp7dds1083w67m2013bk1x5d53";
-  };
-
-  nativeBuildInputs = [ rpmextract ];
-
-  buildInputs = [ python2 ];
-
-  unpackPhase = ''
-    mkdir source
-    cd source
-    rpmextract "$src"
-  '';
-
-  installPhase = ''
-    mkdir $out
-
-    mv --target-directory $out \
-      etc sbin usr/bin usr/lib
-  '';
-
-  postFixup = ''
-    for i in $out/etc/udev/rules.d/*.rules; do
-      substituteInPlace "$i" \
-        --replace '/sbin' "$out/bin"
-    done
-
-    substituteInPlace "$out/etc/udev/rules.d/70-ec2-nvme-devices.rules" \
-      --replace 'ec2nvme-nsid' "$out/lib/udev/ec2nvme-nsid"
-  '';
-
-  meta = {
-    description = "A set of tools for running in EC2";
-    homepage = "https://aws.amazon.com/amazon-linux-ami/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ thefloweringash ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 189992db8026..a5144fa46412 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -139,6 +139,7 @@ mapAliases ({
   draftsight = throw "draftsight has been removed, no longer available as freeware"; # added 2020-08-14
   dvb_apps = throw "dvb_apps has been removed."; # added 2020-11-03
   dwarf_fortress = dwarf-fortress; # added 2016-01-23
+  ec2-utils = amazon-ec2-utils;
   elasticmq = throw "elasticmq has been removed in favour of elasticmq-server-bin"; # added 2021-01-17
   emacsPackagesGen = emacsPackagesFor; # added 2018-08-18
   emacsPackagesNgGen = emacsPackagesFor; # added 2018-08-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 346b6790b751..66a50cf70459 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -839,7 +839,7 @@ in
 
   alpine-make-vm-image = callPackage ../tools/virtualization/alpine-make-vm-image { };
 
-  amazon-ec2-utils = callPackage ../tools/admin/amazon-ec2-utils { };
+  amazon-ec2-utils = callPackage ../tools/virtualization/amazon-ec2-utils { };
 
   amazon-ecs-cli = callPackage ../tools/virtualization/amazon-ecs-cli { };
 
@@ -1023,8 +1023,6 @@ in
 
   ec2_ami_tools = callPackage ../tools/virtualization/ec2-ami-tools { };
 
-  ec2-utils = callPackage ../tools/virtualization/ec2-utils { };
-
   exoscale-cli = callPackage ../tools/admin/exoscale-cli { };
 
   altermime = callPackage ../tools/networking/altermime {};
