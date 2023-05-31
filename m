From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/33] lib/systems: default arm-apple-linux to -gnu ABI
Date: Wed, 31 May 2023 16:53:58 +0000
Message-ID: <235230.patch.637cc8af145b@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/637cc8af145b0a21e719f2aeb907f36513d39b31
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for agreement with gnu-config.
---
 lib/systems/parse.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index bb1c99292781..c1c38e2a7c9b 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -495,7 +495,8 @@ rec {
         /**/ if args ? abi       then getAbi args.abi
         else if isLinux parsed || isWindows parsed then
           if isAarch32 parsed then
-            if lib.versionAtLeast (parsed.cpu.version or "0") "6"
+            if parsed.vendor == vendors.apple then abis.gnu
+            else if lib.versionAtLeast (parsed.cpu.version or "0") "6"
             then abis.gnueabihf
             else abis.gnueabi
           else abis.gnu
