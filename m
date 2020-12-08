From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: mkDefault over the common config
Date: Tue, 08 Dec 2020 23:06:28 +0000
Message-ID: <106395.patch.cf3ed55c29e9@nixpkgs.nixlore.dev>
In-Reply-To: <106395@nixpkgs.nixlore.dev>
References: <106395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106395/commits/cf3ed55c29e9a4ee78cbcd9ea98ec064f6cae156
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the default merging strategy favors enabling options, which
can be detrimental in the hardened case for instance.
---
 pkgs/os-specific/linux/kernel/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index dd3050a93eef..ddad5fbb41ed 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -161,7 +161,7 @@ let
       moduleStructuredConfig = (lib.evalModules {
         modules = [
           module
-          { settings = commonStructuredConfig; _file = "pkgs/os-specific/linux/kernel/common-config.nix"; }
+          { settings = lib.mkDefault commonStructuredConfig; _file = "pkgs/os-specific/linux/kernel/common-config.nix"; }
           { settings = structuredExtraConfig; _file = "structuredExtraConfig"; }
         ]
         ++  structuredConfigFromPatches
