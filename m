From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] lib/systems: default arm-apple-linux to -gnu ABI
Date: Sat, 19 Aug 2023 01:19:16 +0000
Message-ID: <250073.patch.b4f5324499f0@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/b4f5324499f0893f1b70ba094c5f2a2fc885e113
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for agreement with gnu-config.
---
 lib/systems/parse.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 9da9ab2c678a..70dfea23af4f 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -486,7 +486,8 @@ rec {
         /**/ if args ? abi       then getAbi args.abi
         else if isLinux parsed || isWindows parsed then
           if isAarch32 parsed then
-            if lib.versionAtLeast (parsed.cpu.version or "0") "6"
+            if parsed.vendor == vendors.apple then abis.gnu
+            else if lib.versionAtLeast (parsed.cpu.version or "0") "6"
             then abis.gnueabihf
             else abis.gnueabi
           else abis.gnu
