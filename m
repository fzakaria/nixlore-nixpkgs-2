From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/33] lib.systems.parse: do not infer vendor="pc" for *-elf
Date: Wed, 31 May 2023 16:54:13 +0000
Message-ID: <235230.patch.21882ca62be7@nixpkgs.nixlore.dev>
In-Reply-To: <235230@nixpkgs.nixlore.dev>
References: <235230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235230/commits/21882ca62be7d7634326c373a541c062a584436f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 5a059292b50b..185a36af0f98 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -546,8 +546,8 @@ rec {
                     vendors.apple    # nixpkgs-specific behavior
           else if isx86 parsed && isLinux parsed then vendors.pc
           else if ((abi=="eabi" || abi=="eabihf")) && !(isLinux parsed || isNetBSD parsed) then vendor_
-          else if isx86 parsed then vendors.pc
           else if isNone parsed && vendor_ == vendors."" && abi == "elf" then vendors.""
+          else if isx86 parsed then vendors.pc
           else clobberedVendor;
 
       kernel = if hasPrefix "darwin" args.kernel      then getKernel "darwin"
