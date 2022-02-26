From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib/systems/inspect.nix: libc-neutral wording of isMips64{n32,n64}
Date: Sat, 26 Feb 2022 06:44:38 +0000
Message-ID: <161927.patch.a2c24b0341aa@nixpkgs.nixlore.dev>
In-Reply-To: <161927@nixpkgs.nixlore.dev>
References: <161927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161927/commits/a2c24b0341aa07c0849de0fc4f56d134e92b9dcb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The predicate for isMips64n32 matches not only mips64el-*-gnuabin32,
but also mips64el-*-muslabin32.  This is the desired/expected
behavior.  However the definition of isMips64n32 mentions
abis.gnuabin32, which might mislead a reader into believing that the
predicate matches only glibc targets.

This commit inlines the definition of abis.gnuabin32, leaving the
predicate's behavior unchanged while avoiding potential confusion.

Likewise for isMips64n64.
---
 lib/systems/inspect.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 98caf9e78934..2014337c246a 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -19,8 +19,8 @@ rec {
     isMips         = { cpu = { family = "mips"; }; };
     isMips32       = { cpu = { family = "mips"; bits = 32; }; };
     isMips64       = { cpu = { family = "mips"; bits = 64; }; };
-    isMips64n32    = { cpu = { family = "mips"; }; abi = abis.gnuabin32; };
-    isMips64n64    = { cpu = { family = "mips"; }; abi = abis.gnuabi64;  };
+    isMips64n32    = { cpu = { family = "mips"; }; abi = { abi = "n32"; }; };
+    isMips64n64    = { cpu = { family = "mips"; }; abi = { abi = "64";  };  };
     isMmix         = { cpu = { family = "mmix"; }; };
     isRiscV        = { cpu = { family = "riscv"; }; };
     isSparc        = { cpu = { family = "sparc"; }; };
