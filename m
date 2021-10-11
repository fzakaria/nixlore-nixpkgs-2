From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: disable DEBUG_INFO_BTF by default
Date: Mon, 11 Oct 2021 19:37:35 +0000
Message-ID: <141284.patch.1e35d49dbaf1@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284/commits/1e35d49dbaf1c4a51f38424516691ba636d35d08
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It made the ZFS module balloon in size and probably shouldn't be enabled on
production kernels to begin with.

Fixes https://github.com/NixOS/nixpkgs/issues/140851
---
 pkgs/os-specific/linux/kernel/common-config.nix | 7 ++-----
 pkgs/os-specific/linux/kernel/manual-config.nix | 3 ++-
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 717fdaee72a5..3a19f6793946 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -36,11 +36,8 @@ let
 
     debug = {
       # Necessary for BTF
-      DEBUG_INFO                = mkMerge [
-        (whenOlder "5.2" (if (features.debug or false) then yes else no))
-        (whenAtLeast "5.2" yes)
-      ];
-      DEBUG_INFO_BTF            = whenAtLeast "5.2" (option yes);
+      DEBUG_INFO                = mkIf (features.debug or false) yes;
+      DEBUG_INFO_BTF            = mkIf (features.debug or false && whenAtLeast "5.2") (option yes);
       DEBUG_KERNEL              = yes;
       DEBUG_DEVRES              = no;
       DYNAMIC_DEBUG             = yes;
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 5ff9a8be7723..0941535ae0cf 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -315,7 +315,8 @@ stdenv.mkDerivation ((drvAttrs config stdenv.hostPlatform.linux-kernel kernelPat
       ++ optional  (lib.versionAtLeast version "4.14" && lib.versionOlder version "5.8") libelf
       # Removed util-linuxMinimal since it should not be a dependency.
       ++ optionals (lib.versionAtLeast version "4.16") [ bison flex ]
-      ++ optionals (lib.versionAtLeast version "5.2")  [ cpio pahole zlib ]
+      ++ optionals (lib.versionAtLeast version "5.2")  [ cpio zlib ]
+      ++ optional (lib.versionAtLeast version "5.2" && features.debug or false) pahole
       ++ optional  (lib.versionAtLeast version "5.8")  elfutils
       ;
 
