From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux_ck: init at 5.12.0
Date: Thu, 01 Jul 2021 16:18:18 +0000
Message-ID: <128897.patch.36c8ec613473@nixpkgs.nixlore.dev>
In-Reply-To: <128897@nixpkgs.nixlore.dev>
References: <128897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128897/commits/36c8ec613473168b07cb1518a1050043ecaa82b3
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-ck.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  5 +++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-ck.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-ck.nix b/pkgs/os-specific/linux/kernel/linux-ck.nix
new file mode 100644
index 000000000000..99582cd48d8f
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-ck.nix
@@ -0,0 +1,22 @@
+{ stdenv, lib, buildLinux, fetchFromGitHub, ... } @ args:
+
+buildLinux (args // rec {
+  version = "5.12-ck1";
+  modDirVersion = "5.12.0-ck1";
+
+  src = fetchFromGitHub {
+    owner = "ckolivas";
+    repo = "linux";
+    rev = version;
+    sha256 = "sha256-KcURl4Lcaki2SdOIUGoHZYziCqf4iK9Fk67K3WKH3g8=";
+  };
+
+  ignoreConfigErrors = true;
+
+  extraMeta = {
+    branch = "5.12-ck1";
+    maintainers = with lib.maintainers; [ dan4ik605743 ];
+    description = "The Linux-ck kernel and modules with the ck1 patchset featuring MuQSS CPU scheduler";
+    broken = stdenv.isAarch64;
+  };
+} // (args.argsOverride or { }))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 285f9ec31b0c..28bcdaecd64a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20850,6 +20850,11 @@ in
     ];
   };
 
+  linux_ck = callPackage ../os-specific/linux/kernel/linux-ck.nix {
+    kernelPatches = [
+    ];
+  };
+
   /*  Linux kernel modules are inherently tied to a specific kernel.  So
       rather than provide specific instances of those packages for a
       specific kernel, we have a function that builds those packages
