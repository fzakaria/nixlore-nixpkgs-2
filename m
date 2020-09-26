From: "Balazs Lengyel" <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux_next: new function to ease testing the newest kernels
Date: Sat, 26 Sep 2020 14:10:48 +0000
Message-ID: <98865.patch.25ffbb973bfc@nixpkgs.nixlore.dev>
In-Reply-To: <98865@nixpkgs.nixlore.dev>
References: <98865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98865/commits/25ffbb973bfcc3b75f73987ceffe5bbad03b15b7
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-next.nix | 17 +++++++++++++++
 pkgs/top-level/all-packages.nix              | 22 ++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-next.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-next.nix b/pkgs/os-specific/linux/kernel/linux-next.nix
new file mode 100644
index 000000000000..7c9a84e064b1
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-next.nix
@@ -0,0 +1,17 @@
+{ stdenv, buildPackages, fetchurl, perl, buildLinux, modDirVersionArg ? null, lib, date, version, sha256, ... } @ args:
+
+with stdenv.lib;
+
+buildLinux (args // rec {
+  inherit version;
+
+  modDirVersion = if modDirVersionArg == null
+    then lib.strings.concatStringsSep "-" [ version date ]
+    else modDirVersionArg;
+
+  src = fetchurl {
+    url = "https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/snapshot/linux-next-next-${date}.tar.gz";
+    inherit sha256;
+  };
+
+} // (args.argsOverride or {}))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bec49463f9d0..2d48020c252b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19040,6 +19040,27 @@ in
     ];
   };
 
+  # Needs a `date` and a `sha256` argument. If version differs from `linux_testing` it also needs
+  # `extraMeta.branch` and `extraMeta.rc`.
+  linux_next = args: with lib;
+    let
+      defaultArgs = {
+        extraMeta.branch = linux_testing.meta.branch;
+        extraMeta.rc = last (splitString "-" linux_testing.version);
+        kernelPatches = linux_testing.kernelPatches;
+        sha256 = fakeSha256;
+      };
+      combined = recursiveUpdate defaultArgs args;
+      realArgs = { inherit version; } // combined;
+      version =
+        let branch = combined.extraMeta.branch + ".0";
+            rc = combined.extraMeta.rc;
+        in concatStringsSep "-" (
+          # X.Y.0-rcZ-next
+          [branch] ++ optional (rc != "") rc ++ ["next"]
+        );
+    in callPackage ../os-specific/linux/kernel/linux-next.nix realArgs;
+
   /* Linux kernel modules are inherently tied to a specific kernel.  So
      rather than provide specific instances of those packages for a
      specific kernel, we have a function that builds those packages
@@ -19285,6 +19306,7 @@ in
 
   # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
   linuxPackages_testing = linuxPackagesFor pkgs.linux_testing;
+  linuxPackages_next = args: linuxPackagesFor (pkgs.linux_next args);
 
   linuxPackages_custom = { version, src, configfile, allowImportFromDerivation ? true }:
     recurseIntoAttrs (linuxPackagesFor (pkgs.linuxManualConfig {
