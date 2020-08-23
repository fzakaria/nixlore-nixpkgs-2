From: "Joe Hermaszewski" <git@monoid.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvidia_x11_beta: 450.66 -> 440.66.14
Date: Sun, 23 Aug 2020 06:15:39 +0000
Message-ID: <96057.patch.cbf2990bbd19@nixpkgs.nixlore.dev>
In-Reply-To: <96057@nixpkgs.nixlore.dev>
References: <96057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96057/commits/cbf2990bbd19f183d8bc0ebcab069ffbc2a1dc5e
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fetched from a different URL, so allow passing that explicitly.
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 11 +++++++++--
 pkgs/os-specific/linux/nvidia-x11/generic.nix |  8 +++++++-
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index df71a953fee5..ab6a2c6889f2 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -29,8 +29,15 @@ rec {
     }
     else legacy_390;
 
-  # No active beta right now
-  beta = stable;
+  beta = if stdenv.hostPlatform.system == "x86_64-linux"
+    then generic {
+      version = "440.66.14";
+      sha256_64bit = "0zqn552fya4wakjj6ql6xgkk39apn5sa01sdh58dyz05x7fpzdmv";
+      settingsSha256 = "15psxvd65wi6hmxmd2vvsp2v0m07axw613hb355nh15r1dpkr3ma";
+      persistencedSha256 = "13izz9p2kg9g38gf57g3s2sw7wshp1i9m5pzljh9v82c4c22x1fw";
+      url = https://developer.nvidia.com/vulkan-beta-4406614-linux;
+    }
+    else stable;
 
   # Last one supporting x86
   legacy_390 = generic {
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index d62ade04e630..fbeec8623e1e 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -1,4 +1,5 @@
 { version
+, url ? null
 , sha256_32bit ? null
 , sha256_64bit
 , settingsSha256
@@ -41,7 +42,12 @@ let
     builder = ./builder.sh;
 
     src =
-      if stdenv.hostPlatform.system == "x86_64-linux" then
+      if url != null then
+        fetchurl {
+          inherit url;
+          sha256 = if stdenv.hostPlatform.is64bit then sha256_64bit else sha256_32bit;
+        }
+      else if stdenv.hostPlatform.system == "x86_64-linux" then
         fetchurl {
           url = "https://download.nvidia.com/XFree86/Linux-x86_64/${version}/NVIDIA-Linux-x86_64-${version}${pkgSuffix}.run";
           sha256 = sha256_64bit;
