From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/systems/platforms.nix: fix transcription typo in MIPS ABI table
Date: Sat, 26 Feb 2022 06:44:37 +0000
Message-ID: <161927.patch.f6714f14d705@nixpkgs.nixlore.dev>
In-Reply-To: <161927@nixpkgs.nixlore.dev>
References: <161927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161927/commits/f6714f14d705533863f7c75dd1aeb79ed7e21ce2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This corrects a mistake made when transcribing the ABI coordinate of
the first two tuples from https://wiki.debian.org/Multiarch/Tuples
---
 lib/systems/platforms.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 8b7f6fa729a5..f138f0cd2760 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -485,8 +485,8 @@ rec {
   # MIPS ABI table transcribed from here: https://wiki.debian.org/Multiarch/Tuples
 
   # can execute on 32bit chip
-  mips-linux-gnuabin32          = { config = "mips-linux-gnuabin32";          gcc = { arch = "mips32r2"; abi = "o32"; float = "hard"; }; };
-  mipsel-linux-gnuabin32        = { config = "mipsel-linux-gnuabin32";        gcc = { arch = "mips32r2"; abi = "o32"; float = "hard"; }; };
+  mips-linux-gnu                = { config = "mips-linux-gnu";                gcc = { arch = "mips32r2"; abi = "o32"; float = "hard"; }; };
+  mipsel-linux-gnu              = { config = "mipsel-linux-gnu";              gcc = { arch = "mips32r2"; abi = "o32"; float = "hard"; }; };
   mipsisa32r6-linux-gnu         = { config = "mipsisa32r6-linux-gnu";         gcc = { arch = "mips32r6"; abi = "o32"; float = "hard"; }; };
   mipsisa32r6el-linux-gnu       = { config = "mipsisa32r6el-linux-gnu";       gcc = { arch = "mips32r6"; abi = "o32"; float = "hard"; }; };
 
