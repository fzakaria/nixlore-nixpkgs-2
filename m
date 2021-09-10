From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.bbswitch: use kernel's make flags
Date: Fri, 10 Sep 2021 21:43:26 +0000
Message-ID: <137322.patch.98018cce2c85@nixpkgs.nixlore.dev>
In-Reply-To: <137322@nixpkgs.nixlore.dev>
References: <137322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137322/commits/98018cce2c85bf73b651e608ab797c9d96b9d737
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be using whatever makeflags were used to build the kernel
itself, otherwise clang-built kernels cannot use the module.
---
 pkgs/os-specific/linux/bbswitch/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
index a64e1297ea01..fbd34afdaf8f 100644
--- a/pkgs/os-specific/linux/bbswitch/default.nix
+++ b/pkgs/os-specific/linux/bbswitch/default.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation {
       --replace "/lib/modules" "${kernel.dev}/lib/modules"
   '';
 
+  makeFlags = kernel.makeFlags;
+
   installPhase = ''
     mkdir -p $out/lib/modules/${kernel.modDirVersion}/misc
     cp bbswitch.ko $out/lib/modules/${kernel.modDirVersion}/misc
