From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/27] lib/systems: fix abi inference for aarch32-linux
Date: Sat, 19 Aug 2023 01:19:19 +0000
Message-ID: <250073.patch.1ce8f0380adc@nixpkgs.nixlore.dev>
In-Reply-To: <250073@nixpkgs.nixlore.dev>
References: <250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250073/commits/1ce8f0380adc23a09f6f180d868a9203ae8d6d42
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index f76434a320e4..6f476e30823e 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -489,6 +489,7 @@ rec {
         else if isLinux parsed || isWindows parsed then
           if isAarch32 parsed then
             if parsed.vendor == vendors.apple then abis.gnu
+            else if isLinux parsed then abis.gnu
             else if lib.versionAtLeast (parsed.cpu.version or "0") "6"
             then abis.gnueabihf
             else abis.gnueabi
