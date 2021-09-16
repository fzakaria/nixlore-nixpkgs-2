From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: make configuration composable
Date: Thu, 16 Sep 2021 02:58:32 +0000
Message-ID: <138086.patch.7f6600dc58d3@nixpkgs.nixlore.dev>
In-Reply-To: <138086@nixpkgs.nixlore.dev>
References: <138086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138086/commits/7f6600dc58d3f81c6c210bea8a8a06fbe99368d3
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit allows to opt out of parts of configuration like:
```
  boot.kernel.features = {
    video = false;
    sound = false;
    media = false;
    virtualisation = false;
    debug = false;
    wireless = false;
    external-firmware = false;
    staging = false;
    zram = false;
    brcmfmac = false;
  };
```

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 1ce4a21e2424..cb4c9a6e865d 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -23,7 +23,7 @@ let
 
 
   # configuration items have to be part of a subattrs
-  flattenKConf =  nested: mapAttrs (_: head) (zipAttrs (attrValues nested));
+  flattenKConf =  nested: mapAttrs (_: head) (zipAttrs (attrValues (filterAttrs (n: _v: features.${n} or true) nested)));
 
   whenPlatformHasEBPFJit =
     mkIf (stdenv.hostPlatform.isAarch32 ||
