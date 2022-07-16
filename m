From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] linuxKernels.kernels.linux_xanmod: don't set `-Werror` by default
Date: Sat, 16 Jul 2022 22:28:22 +0000
Message-ID: <181771.patch.842f0722a397@nixpkgs.nixlore.dev>
In-Reply-To: <181771@nixpkgs.nixlore.dev>
References: <181771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181771/commits/842f0722a39714a8cb62c6a0eb82113cf1587651
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: fortune <lythe1107@gmail.com>
(cherry picked from commit 58b3f6693151d6c3d4a3f542be4f7dfa429519e4)
---
 pkgs/os-specific/linux/kernel/xanmod-kernels.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
index 205a52608408..761426da865d 100644
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
@@ -28,6 +28,9 @@ let
       with lib.kernel;
       with (lib.kernel.whenHelpers version);
       {
+        # TODO: remove this once https://github.com/NixOS/nixpkgs/pull/175433 is in master
+        WERROR = no;
+
         # removed options
         CFS_BANDWIDTH = lib.mkForce (option no);
         RT_GROUP_SCHED = lib.mkForce (option no);
