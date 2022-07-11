From: "Dominique Martinet" <dominique.martinet@atmark-techno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "linux-kernel: disable BTF on 32-bit platforms on kernels 5.15+"
Date: Mon, 11 Jul 2022 01:35:29 +0000
Message-ID: <181031.patch.4b4576faf945@nixpkgs.nixlore.dev>
In-Reply-To: <181031@nixpkgs.nixlore.dev>
References: <181031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181031/commits/4b4576faf9452e394309219b38d9dc6c13c429ff
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 79e05fb16b1af292e50cc0c479809cc66b47b087.

broken 32bit BTF builds got fixed in #175467 by switching libbpf from
libelf to elfutils, as a side-product of the upgrade, so we don't need
this anymore.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 59f89296dcd9..1962b5ba5aa2 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -44,8 +44,7 @@ let
       # Reduced debug info conflict with BTF and have been enabled in
       # aarch64 defconfig since 5.13
       DEBUG_INFO_REDUCED        = whenAtLeast "5.13" (option no);
-      # Disabled on 32-bit platforms, fails to build on 5.15+ with `Failed to parse base BTF 'vmlinux': -22`
-      DEBUG_INFO_BTF            = whenAtLeast "5.2" (option (if stdenv.hostPlatform.is32bit && (versionAtLeast version "5.15") then no else yes));
+      DEBUG_INFO_BTF            = whenAtLeast "5.2" (option yes);
       BPF_LSM                   = whenAtLeast "5.7" (option yes);
       DEBUG_KERNEL              = yes;
       DEBUG_DEVRES              = no;
