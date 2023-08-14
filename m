From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] lib/systems: fix abi inference for aarch32-linux
Date: Mon, 14 Aug 2023 10:14:45 +0000
Message-ID: <249090.patch.6048cc2c35bb@nixpkgs.nixlore.dev>
In-Reply-To: <249090@nixpkgs.nixlore.dev>
References: <249090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249090/commits/6048cc2c35bbcb811738b1beca39527803a5b5cd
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
