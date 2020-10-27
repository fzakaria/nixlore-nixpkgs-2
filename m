From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: Allow extraMeta from top level
Date: Tue, 27 Oct 2020 19:30:40 +0000
Message-ID: <101870.patch.72f953ca5fb8@nixpkgs.nixlore.dev>
In-Reply-To: <101870@nixpkgs.nixlore.dev>
References: <101870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101870/commits/72f953ca5fb8006a60f68d785d2fb195e7b3dc4d
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way it will be possible to add `extraMeta.broken = true` to any
top level kernel definition.
Other metadata can be added this way as well.
---
 pkgs/os-specific/linux/kernel/linux-4.14.nix             | 2 +-
 pkgs/os-specific/linux/kernel/linux-4.19.nix             | 2 +-
 pkgs/os-specific/linux/kernel/linux-4.4.nix              | 5 ++++-
 pkgs/os-specific/linux/kernel/linux-4.9.nix              | 4 +++-
 pkgs/os-specific/linux/kernel/linux-5.4.nix              | 2 +-
 pkgs/os-specific/linux/kernel/linux-5.8.nix              | 2 +-
 pkgs/os-specific/linux/kernel/linux-5.9.nix              | 2 +-
 pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix  | 9 ++++++---
 pkgs/os-specific/linux/kernel/linux-mptcp-94.nix         | 7 +++++--
 pkgs/os-specific/linux/kernel/linux-mptcp-95.nix         | 7 +++++--
 pkgs/os-specific/linux/kernel/linux-rpi.nix              | 4 ++--
 pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix | 2 +-
 pkgs/os-specific/linux/kernel/linux-testing.nix          | 9 +++++----
 pkgs/os-specific/linux/kernel/linux-zen.nix              | 2 +-
 14 files changed, 37 insertions(+), 22 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-4.14.nix b/pkgs/os-specific/linux/kernel/linux-4.14.nix
index cdbedb34f8d8..85a6151beac5 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.14.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.14.nix
@@ -9,7 +9,7 @@ buildLinux (args // rec {
   modDirVersion = if (modDirVersionArg == null) then concatStringsSep "." (take 3 (splitVersion "${version}.0")) else modDirVersionArg;
 
   # branchVersion needs to be x.y
-  extraMeta.branch = versions.majorMinor version;
+  extraMeta = { branch = versions.majorMinor version; } // (args.extraMeta or {});
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v4.x/linux-${version}.tar.xz";
diff --git a/pkgs/os-specific/linux/kernel/linux-4.19.nix b/pkgs/os-specific/linux/kernel/linux-4.19.nix
index 4c0d7b06ef4d..93d7ff8d3ba3 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.19.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.19.nix
@@ -9,7 +9,7 @@ buildLinux (args // rec {
   modDirVersion = if (modDirVersionArg == null) then concatStringsSep "." (take 3 (splitVersion "${version}.0")) else modDirVersionArg;
 
   # branchVersion needs to be x.y
-  extraMeta.branch = versions.majorMinor version;
+  extraMeta = { branch = versions.majorMinor version; } // (args.extraMeta or {});
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v4.x/linux-${version}.tar.xz";
diff --git a/pkgs/os-specific/linux/kernel/linux-4.4.nix b/pkgs/os-specific/linux/kernel/linux-4.4.nix
index 539a783e0af2..14f21e714e58 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.4.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.4.nix
@@ -1,8 +1,11 @@
 { stdenv, buildPackages, fetchurl, perl, buildLinux, ... } @ args:
 
+with stdenv.lib;
+
 buildLinux (args // rec {
+
   version = "4.4.240";
-  extraMeta.branch = "4.4";
+  extraMeta = { branch = versions.majorMinor version; } // (args.extraMeta or {});
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v4.x/linux-${version}.tar.xz";
diff --git a/pkgs/os-specific/linux/kernel/linux-4.9.nix b/pkgs/os-specific/linux/kernel/linux-4.9.nix
index 58ae2945427b..0ccb76da6010 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.9.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.9.nix
@@ -1,8 +1,10 @@
 { stdenv, buildPackages, fetchurl, perl, buildLinux, ... } @ args:
 
+with stdenv.lib;
+
 buildLinux (args // rec {
   version = "4.9.240";
-  extraMeta.branch = "4.9";
+  extraMeta = { branch = versions.majorMinor version; } // (args.extraMeta or {});
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v4.x/linux-${version}.tar.xz";
diff --git a/pkgs/os-specific/linux/kernel/linux-5.4.nix b/pkgs/os-specific/linux/kernel/linux-5.4.nix
index 9203321f1f78..0419732448ed 100644
--- a/pkgs/os-specific/linux/kernel/linux-5.4.nix
+++ b/pkgs/os-specific/linux/kernel/linux-5.4.nix
@@ -9,7 +9,7 @@ buildLinux (args // rec {
   modDirVersion = if (modDirVersionArg == null) then concatStringsSep "." (take 3 (splitVersion "${version}.0")) else modDirVersionArg;
 
   # branchVersion needs to be x.y
-  extraMeta.branch = versions.majorMinor version;
+  extraMeta = { branch = versions.majorMinor version; } // (args.extraMeta or {});
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v5.x/linux-${version}.tar.xz";
diff --git a/pkgs/os-specific/linux/kernel/linux-5.8.nix b/pkgs/os-specific/linux/kernel/linux-5.8.nix
index 35bc489c3c55..bc67ef3a5599 100644
--- a/pkgs/os-specific/linux/kernel/linux-5.8.nix
+++ b/pkgs/os-specific/linux/kernel/linux-5.8.nix
@@ -9,7 +9,7 @@ buildLinux (args // rec {
   modDirVersion = if (modDirVersionArg == null) then concatStringsSep "." (take 3 (splitVersion "${version}.0")) else modDirVersionArg;
 
   # branchVersion needs to be x.y
-  extraMeta.branch = versions.majorMinor version;
+  extraMeta = { branch = versions.majorMinor version; } // (args.extraMeta or {});
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v5.x/linux-${version}.tar.xz";
diff --git a/pkgs/os-specific/linux/kernel/linux-5.9.nix b/pkgs/os-specific/linux/kernel/linux-5.9.nix
index d96dd841d8a9..0266a3d47c7b 100644
--- a/pkgs/os-specific/linux/kernel/linux-5.9.nix
+++ b/pkgs/os-specific/linux/kernel/linux-5.9.nix
@@ -9,7 +9,7 @@ buildLinux (args // rec {
   modDirVersion = if (modDirVersionArg == null) then concatStringsSep "." (take 3 (splitVersion "${version}.0")) else modDirVersionArg;
 
   # branchVersion needs to be x.y
-  extraMeta.branch = versions.majorMinor version;
+  extraMeta = { branch = versions.majorMinor version; } // (args.extraMeta or {});
 
   src = fetchurl {
     url = "mirror://kernel/linux/kernel/v5.x/linux-${version}.tar.xz";
diff --git a/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix b/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix
index ba37c71d1345..198415515c52 100644
--- a/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix
+++ b/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix
@@ -1,5 +1,7 @@
 { stdenv, buildPackages, fetchFromGitHub, perl, buildLinux, libelf, utillinux, ... } @ args:
 
+with stdenv.lib;
+
 buildLinux (args // rec {
   version = "4.14.165-172";
 
@@ -7,7 +9,10 @@ buildLinux (args // rec {
   modDirVersion = "4.14.165";
 
   # branchVersion needs to be x.y.
-  extraMeta.branch = "4.14";
+  extraMeta = {
+    branch = versions.majorMinor version;
+    platforms = [ "armv7l-linux" ];
+  } // (args.extraMeta or {});
 
   src = fetchFromGitHub {
     owner = "hardkernel";
@@ -28,6 +33,4 @@ buildLinux (args // rec {
 
   '' + (args.extraConfig or "");
 
-  extraMeta.platforms = [ "armv7l-linux" ];
-
 } // (args.argsOverride or {}))
diff --git a/pkgs/os-specific/linux/kernel/linux-mptcp-94.nix b/pkgs/os-specific/linux/kernel/linux-mptcp-94.nix
index e53c3ceb5c46..f3724c3d175f 100644
--- a/pkgs/os-specific/linux/kernel/linux-mptcp-94.nix
+++ b/pkgs/os-specific/linux/kernel/linux-mptcp-94.nix
@@ -1,4 +1,7 @@
 { stdenv, buildPackages, fetchFromGitHub, perl, buildLinux, structuredExtraConfig ? {}, ... } @ args:
+
+with stdenv.lib;
+
 let
   mptcpVersion = "0.94.6";
   modDirVersion = "4.14.127";
@@ -8,9 +11,9 @@ buildLinux ({
   inherit modDirVersion;
 
   extraMeta = {
-    branch = "4.4";
+    branch = versions.majorMinor version;
     maintainers = with stdenv.lib.maintainers; [ teto layus ];
-  };
+  } // (args.extraMeta or {});
 
   src = fetchFromGitHub {
     owner = "multipath-tcp";
diff --git a/pkgs/os-specific/linux/kernel/linux-mptcp-95.nix b/pkgs/os-specific/linux/kernel/linux-mptcp-95.nix
index ad933ff63a7a..ff22e3d77d2e 100644
--- a/pkgs/os-specific/linux/kernel/linux-mptcp-95.nix
+++ b/pkgs/os-specific/linux/kernel/linux-mptcp-95.nix
@@ -1,4 +1,7 @@
 { stdenv, buildPackages, fetchFromGitHub, perl, buildLinux, structuredExtraConfig ? {}, ... } @ args:
+
+with stdenv.lib;
+
 let
   mptcpVersion = "0.95";
   modDirVersion = "4.19.55";
@@ -8,9 +11,9 @@ buildLinux ({
   inherit modDirVersion;
 
   extraMeta = {
-    branch = "4.19";
+    branch = versions.majorMinor version;
     maintainers = with stdenv.lib.maintainers; [ teto layus ];
-  };
+  } // (args.extraMeta or {});
 
   src = fetchFromGitHub {
     owner = "multipath-tcp";
diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index a3d2bfd4836c..a368c084e21e 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -26,13 +26,13 @@ lib.overrideDerivation (buildLinux (args // {
     efiBootStub = false;
   } // (args.features or {});
 
-  extraMeta = if (rpiVersion < 3) then {
+  extraMeta = (if (rpiVersion < 3) then {
     platforms = with lib.platforms; [ arm ];
     hydraPlatforms = [];
   } else {
     platforms = with lib.platforms; [ arm aarch64 ];
     hydraPlatforms = [ "aarch64-linux" ];
-  };
+  }) // (args.extraMeta or {});
 } // (args.argsOverride or {}))) (oldAttrs: {
   postConfigure = ''
     # The v7 defconfig has this set to '-v7' which screws up our modDirVersion.
diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
index 81dcb5d4563b..aec492a49264 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
@@ -18,6 +18,6 @@ buildLinux (args // {
     hydraPlatforms = []; # Should the testing kernels ever be built on Hydra?
     maintainers = with stdenv.lib.maintainers; [ davidak chiiruno ];
     platforms = [ "x86_64-linux" ];
-  };
+  } // (args.extraMeta or {});
 
 } // (args.argsOverride or {}))
diff --git a/pkgs/os-specific/linux/kernel/linux-testing.nix b/pkgs/os-specific/linux/kernel/linux-testing.nix
index 29f1aad2e485..0a2347f757d3 100644
--- a/pkgs/os-specific/linux/kernel/linux-testing.nix
+++ b/pkgs/os-specific/linux/kernel/linux-testing.nix
@@ -4,7 +4,11 @@ with stdenv.lib;
 
 buildLinux (args // rec {
   version = "5.10-rc1";
-  extraMeta.branch = "5.10";
+
+  extraMeta = {
+    branch = versions.majorMinor version;
+    hydraPlatforms = [];
+  } // (args.extraMeta or {});
 
   # modDirVersion needs to be x.y.z, will always add .0
   modDirVersion = if (modDirVersionArg == null) then builtins.replaceStrings ["-"] [".0-"] version else modDirVersionArg;
@@ -14,7 +18,4 @@ buildLinux (args // rec {
     sha256 = "1s4ywf93xrlkjjq3c4142qhmsvx3kl0xwkbc09ss6gln8lwqnga8";
   };
 
-  # Should the testing kernels ever be built on Hydra?
-  extraMeta.hydraPlatforms = [];
-
 } // (args.argsOverride or {}))
diff --git a/pkgs/os-specific/linux/kernel/linux-zen.nix b/pkgs/os-specific/linux/kernel/linux-zen.nix
index 947aa7c19ab3..d5b60d645abe 100644
--- a/pkgs/os-specific/linux/kernel/linux-zen.nix
+++ b/pkgs/os-specific/linux/kernel/linux-zen.nix
@@ -18,6 +18,6 @@ buildLinux (args // {
   extraMeta = {
     branch = "5.8/master";
     maintainers = with stdenv.lib.maintainers; [ atemu ];
-  };
+  } // (args.extraMeta or {});
 
 } // (args.argsOverride or {}))
