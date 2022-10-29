From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msrtool: Make the tool available only on x86 Linux
Date: Sat, 29 Oct 2022 07:33:54 +0000
Message-ID: <198416.patch.c177c9adae65@nixpkgs.nixlore.dev>
In-Reply-To: <198416@nixpkgs.nixlore.dev>
References: <198416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198416/commits/c177c9adae65b009281246a29e8189c0914c3214
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Linux this tool reads Model Specific Registers (MSRs) from
/dev/cpu/<cpu_num>/msr, a device implemented exclusively for x86
instruction set CPUs. It doesn't make sense to offer it on other
platforms.
---
 pkgs/tools/misc/coreboot-utils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 9132c9502a78..5bca03075bf8 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -38,6 +38,7 @@ let
     msrtool = generic {
       pname = "msrtool";
       meta.description = "Dump chipset-specific MSR registers";
+      meta.platforms = [ "x86_64-linux" "i686-linux" ];
       buildInputs = [ pciutils zlib ];
       preConfigure = "export INSTALL=install";
     };
