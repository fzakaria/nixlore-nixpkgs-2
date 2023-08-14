From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] lib/systems: move powerpc64-be ABI-defaulting out of the parser
Date: Mon, 14 Aug 2023 10:14:41 +0000
Message-ID: <249090.patch.62de3d00099f@nixpkgs.nixlore.dev>
In-Reply-To: <249090@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090/commits/62de3d00099fc1076bf0a4d1248fbda5701d97ed
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In PR #182807 we decided that big-endian PowerPC64 should default to
the new elfv2 ABI.  The implementation in that PR did the defaulting
by adding two lines in the *triple parser*, which is turning out to
be problematic; it means that our parse-then-unparse roundtrip
disagrees with gnu-config.

This commit therefore reverts just those two lines.  If the
defaulting logic needs to be moved elsewhere that should be done.

https://github.com/NixOS/nixpkgs/pull/182807/files#r1234650738
---
 lib/systems/parse.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 1a42adb35394..9da9ab2c678a 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -489,8 +489,6 @@ rec {
             if lib.versionAtLeast (parsed.cpu.version or "0") "6"
             then abis.gnueabihf
             else abis.gnueabi
-          # Default ppc64 BE to ELFv2
-          else if isPower64 parsed && isBigEndian parsed then abis.gnuabielfv2
           else abis.gnu
         else                     abis.unknown;
     };
