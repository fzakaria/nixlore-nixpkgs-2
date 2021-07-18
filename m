From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages_testing.nvidia_x11: patch for 5.14
Date: Sun, 18 Jul 2021 18:15:31 +0000
Message-ID: <130572.patch.6b46ba3b1e34@nixpkgs.nixlore.dev>
In-Reply-To: <130572@nixpkgs.nixlore.dev>
References: <130572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130572/commits/6b46ba3b1e343c09b6e10aa7e6cc9df19ebeacab
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index d763c1576cd8..1873f0cee157 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -14,6 +14,14 @@ let
 
   kernel = callPackage # a hacky way of extracting parameters from callPackage
     ({ kernel, libsOnly ? false }: if libsOnly then { } else kernel) { };
+
+  fixKernel5_14 = lib.optional (lib.versionAtLeast (kernel.version or "0") "5.14")
+    (fetchpatch {
+      url = "https://gist.github.com/joanbm/144a965c36fc1dc0d1f1b9be3438a368/raw/73c41bc2910e1df24fcc34c6ebb9945ba7677fee/nvidia-fix-linux-5.14.patch";
+      sha256 = "042zyspddka1acmli9l4h4cbzpfgq8a9lcdwjgwjr0npdgqk3j3f";
+      stripLen = 1;
+      extraPrefix = "kernel/";
+    });
 in
 rec {
   # Policy: use the highest stable version as the default (on our master).
@@ -31,6 +39,8 @@ rec {
     sha256_64bit = "04w9nmi3vyww07pmgbd2r1x37s5p6xiy4qg9s06a1kjwzpm59xfd";
     settingsSha256 = "Ohbkm7j0/V0kzcxfsHujBkrdnaefneoLutf2Rju2hIQ=";
     persistencedSha256 = "1gfj4ffkidbhgjzdi6sv2sngdcb27w7b0rvfnj129rs36mcxy02j";
+
+    patches = fixKernel5_14;
   };
 
   # Vulkan developer beta driver
