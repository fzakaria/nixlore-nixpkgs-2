From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mips64el: add support for mips64el-linux-musl
Date: Sat, 26 Feb 2022 06:44:39 +0000
Message-ID: <161927.patch.b8c418e5f1e6@nixpkgs.nixlore.dev>
In-Reply-To: <161927@nixpkgs.nixlore.dev>
References: <161927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161927/commits/b8c418e5f1e6cccd70bda82101b813f01cc54012
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is used in the bootstrap process, which involves cross-compiling
a statically-linked nix binary.
---
 lib/systems/inspect.nix  | 3 ++-
 lib/systems/parse.nix    | 2 ++
 pkgs/top-level/stage.nix | 5 ++++-
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 2014337c246a..6b4bf1673731 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -20,7 +20,8 @@ rec {
     isMips32       = { cpu = { family = "mips"; bits = 32; }; };
     isMips64       = { cpu = { family = "mips"; bits = 64; }; };
     isMips64n32    = { cpu = { family = "mips"; }; abi = { abi = "n32"; }; };
-    isMips64n64    = { cpu = { family = "mips"; }; abi = { abi = "64";  };  };
+    isMips64n64    =[{ cpu = { family = "mips"; }; abi = { abi = "64";  };  }
+                     { cpu = { family = "mips"; bits = 64; }; abi = { name = "musl";  };  } ];
     isMmix         = { cpu = { family = "mmix"; }; };
     isRiscV        = { cpu = { family = "riscv"; }; };
     isSparc        = { cpu = { family = "sparc"; }; };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 53024d1558bd..9e44a021f05e 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -359,11 +359,13 @@ rec {
       ];
     };
     gnuabi64     = { abi = "64"; };
+    muslabi64    = { abi = "64"; };
 
     # NOTE: abi=n32 requires a 64-bit MIPS chip!  That is not a typo.
     # It is basically the 64-bit abi with 32-bit pointers.  Details:
     # https://www.linux-mips.org/pub/linux/mips/doc/ABI/MIPS-N32-ABI-Handbook.pdf
     gnuabin32    = { abi = "n32"; };
+    muslabin32   = { abi = "n32"; };
 
     musleabi     = { float = "soft"; };
     musleabihf   = { float = "hard"; };
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 9d34ddb3685f..88e3dd440273 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -247,7 +247,10 @@ let
             musleabi = lib.systems.parse.abis.musleabi;
             musleabihf = lib.systems.parse.abis.musleabihf;
           }.${stdenv.hostPlatform.parsed.abi.name}
-            or lib.systems.parse.abis.musl;
+            or (if      stdenv.hostPlatform.isMips64n32 then lib.systems.parse.abis.muslabin32
+                # commented out because glibc does not yet understand *-muslabi64
+                #else if stdenv.hostPlatform.isMips64n64 then lib.systems.parse.abis.muslabi64
+                else lib.systems.parse.abis.musl);
         };
       } // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
         gcc.abi = "elfv2";
