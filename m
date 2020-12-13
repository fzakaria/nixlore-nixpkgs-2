From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] [fixup] fix buildDTBs definition
Date: Sun, 13 Dec 2020 19:43:04 +0000
Message-ID: <106846.patch.d78bb1152f35@nixpkgs.nixlore.dev>
In-Reply-To: <106846@nixpkgs.nixlore.dev>
References: <106846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106846/commits/d78bb1152f354c7b73a48d43156de5147f3b032c
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 4b0f28c5050e..c8b6ccf678cc 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -56,7 +56,6 @@ let
   # Dependencies that are required to build kernel modules
   moduleBuildDependencies = optional (lib.versionAtLeast version "4.14") libelf;
 
-  buildDTBs = stdenv.platform.kernelDTB or false;
 
   installkernel = writeTextFile { name = "installkernel"; executable=true; text = ''
     #!${stdenv.shell} -e
@@ -90,6 +89,11 @@ let
 
       isModular = config.isYes "MODULES";
 
+      # If the kernel config option for building DTBs is set, that
+      # takes priority. Otherwise, check if DTBs are usually enabled
+      # on the platform we're building for.
+      buildDTBs = if config.isSet "DTB" then config.isYes "DTB" else stdenv.hostPlatform.linux-kernel.DTB or false;
+
       installsFirmware = (config.isEnabled "FW_LOADER") &&
         (isModular || (config.isDisabled "FIRMWARE_IN_KERNEL")) &&
         (lib.versionOlder version "4.14");
