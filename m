From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] darwin.libunwind: remove and add to darwin-alaises
Date: Thu, 21 Sep 2023 22:35:25 +0000
Message-ID: <256590.patch.482de00775d5@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590/commits/482de00775d5783c97b4c9c588aeec0a0af063ae
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-sdk-11.0/default.nix           |  7 +++++--
 .../darwin/apple-source-releases/default.nix    |  3 ---
 .../apple-source-releases/libunwind/default.nix | 17 -----------------
 .../apple-source-releases/macos-11.0.1.nix      |  1 -
 pkgs/top-level/darwin-aliases.nix               |  1 +
 pkgs/top-level/darwin-packages.nix              |  2 +-
 6 files changed, 7 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/libunwind/default.nix

diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
index 238c1b7e460b..e246512ecef2 100644
--- a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
+++ b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
@@ -90,6 +90,11 @@ let
   packages = stdenvs // {
     inherit (callPackage ./apple_sdk.nix { }) frameworks libs;
 
+    libunwind = (
+      pkgs.darwin.libunwind
+      or lib.throw "darwin.apple_sdk_11_0.libunwind has been removed, please use libunwind instead"
+    );
+
     # TODO: this is nice to be private. is it worth the callPackage above?
     # Probably, I don't think that callPackage costs much at all.
     inherit MacOSX-SDK CLTools_Executables;
@@ -98,7 +103,6 @@ let
     LibsystemCross = pkgs.darwin.Libsystem;
     libcharset = callPackage ./libcharset.nix { };
     libcompression = callPackage ./libcompression.nix { };
-    libunwind = callPackage ./libunwind.nix { };
     libnetwork = callPackage ./libnetwork.nix { };
     libpm = callPackage ./libpm.nix { };
     # Avoid introducing a new objc4 if stdenv already has one, to prevent
@@ -137,7 +141,6 @@ let
           Security
           configd
           libcharset
-          libunwind
           objc4
           ;
         apple_sdk = prev.darwin.apple_sdk_11_0;
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 7130fa89ffc7..472824c1e758 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -26,7 +26,6 @@ let
       libplatform   = "126.50.8";
       mDNSResponder = "765.50.9";
       libutil       = "47.30.1";
-      libunwind     = "35.3";
       Libc          = "1158.50.2";
       dtrace        = "209.50.12";
       libpthread    = "218.60.3";
@@ -66,7 +65,6 @@ let
       IOKit         = "";
 
       libutil       = "43";
-      libunwind     = "35.3";
       Librpcsvc     = "26";
       developer_cmds= "62";
       network_cmds  = "481.20.1";
@@ -286,7 +284,6 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
     libresolv       = applePackage "libresolv"         "osx-10.12.6"     "sha256-FtvwjJKSFX6j9APYPC8WLXVOjbHLZa1Gcoc8yxLy8qE=" {};
     Libsystem       = applePackage "Libsystem"         "osx-10.12.6"     "sha256-zvRdCP//TjKCGAqm/5nJXPppshU1cv2fg/L/yK/olGQ=" {};
     libutil         = applePackage "libutil"           "osx-10.12.6"     "sha256-4PFuk+CTLwvd/Ll9GLBkiIM0Sh/CVaiKwh5m1noheRs=" {};
-    libunwind       = applePackage "libunwind"         "osx-10.12.6"     "sha256-CC0sndP/mKYe3dZu3v7fjuDASV4V4w7dAcnWMvpoquE=" {};
     mDNSResponder   = applePackage "mDNSResponder"     "osx-10.12.6"     "sha256-ddZr6tropkpdMJhq/kUlm3OwO8b0yxtkrMpwec8R4FY=" {};
     objc4           = applePackage "objc4"             "osx-10.12.6"     "sha256-ZsxRpdsfv3Dxs7yBBCkjbKXKR6aXwkEpxc1XYXz7ueM=" {};
     ppp             = applePackage "ppp"               "osx-10.12.6"     "sha256-M1zoEjjeKIDUEP6ACbpUJk3OXjobw4g/qzUmxGdX1J0=" {};
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libunwind/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libunwind/default.nix
deleted file mode 100644
index df3c5650452d..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/libunwind/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ lib, appleDerivation }:
-
-appleDerivation {
-  dontBuild = true;
-
-  # install headers only
-  installPhase = ''
-    mkdir -p $out/lib
-    cp -R include $out/include
-  '';
-
-  meta = with lib; {
-    maintainers = with maintainers; [ copumpkin lnl7 ];
-    platforms   = platforms.darwin;
-    license     = licenses.apple-psl20;
-  };
-}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/macos-11.0.1.nix b/pkgs/os-specific/darwin/apple-source-releases/macos-11.0.1.nix
index 2de90a023676..6f93e1008191 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/macos-11.0.1.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/macos-11.0.1.nix
@@ -31,7 +31,6 @@ libmalloc = applePackage' "libmalloc" "317.40.8" "macos-11.0.1" "sha256-Tdhb0mq3
 libplatform = applePackage' "libplatform" "254.40.4" "macos-11.0.1" "1qf3ri0yd8b1xjln1j1gyx7ks6k3a2jhd63blyvfby75y9s7flky" {};
 libpthread = applePackage' "libpthread" "454.40.3" "macos-11.0.1" "0zljbw8mpb80n1if65hhi9lkgwbgjr8vc9wvf7q1nl3mzyl35f8p" {};
 libresolv = applePackage' "libresolv" "68" "macos-11.0.1" "045ahh8nvaam9whryc2f5g5xagwp7d187r80kcff82snp5p66aq1" {};
-libunwind = applePackage' "libunwind" "200.10" "macos-11.0.1" "0wa4ssr7skn5j0ncm1rigd56qmbs982zvwr3qpjn28krwp8wvigd" {};
 libutil = applePackage' "libutil" "58.40.2" "macos-11.0.1" "11s0vizk7bg0k0yjx21j8vaji4j4vk57131qbp07i9lpksb3bcy4" {};
 mDNSResponder = applePackage' "mDNSResponder" "1310.40.42" "macos-11.0.1" "0xxrqqbqsf0pagfs1yzwfbwf7lhr0sns97k18y7kh4ri0p09h44c" {};
 network_cmds = applePackage' "network_cmds" "606.40.2" "macos-11.0.1" "1jsy13nraarafq6wmgh3wyir8wrwfra148xsjns7cw7q5xn40a1w" {};
diff --git a/pkgs/top-level/darwin-aliases.nix b/pkgs/top-level/darwin-aliases.nix
index 1fc333501cf2..c008bea3102f 100644
--- a/pkgs/top-level/darwin-aliases.nix
+++ b/pkgs/top-level/darwin-aliases.nix
@@ -66,6 +66,7 @@ mapAliases ({
 
   libiconv = pkgs.libiconv; # 2024-03-27
   libtapi = pkgs.libtapi; # added 2024-05-15
+  libunwind = pkgs.libunwind; # added 2024-05-15
 
   ### O ###
 
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index ad5f17a48d1d..8b3ba055ae9b 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -64,7 +64,7 @@ makeScopeWithSplicing' {
       if useAppleSDKLibs
         then apple_sdk
         else appleSourcePackages
-    ) ["Libsystem" "LibsystemCross" "libcharset" "libunwind" "objc4" "configd" "IOKit"]
+    ) ["Libsystem" "LibsystemCross" "libcharset" "objc4" "configd" "IOKit"]
   ) // {
     inherit (
       if useAppleSDKLibs
