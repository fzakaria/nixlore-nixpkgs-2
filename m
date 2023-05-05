From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/kernel/generic.nix: assert if constraints would be ignored
Date: Fri, 05 May 2023 04:55:55 +0000
Message-ID: <230036.patch.21e8271b8218@nixpkgs.nixlore.dev>
In-Reply-To: <230036@nixpkgs.nixlore.dev>
References: <230036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230036/commits/21e8271b82186f784370eb665a664b72f5be3077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be a real mess with the naming of the attribute
which contains structured extra configuration:

- Nixpkgs' linux kernel expression uses structuredExtraConfig.
- NixOS uses extraStructuredConfig.
- Nixpkgs' kernelPatches use extraStructuredConfig.

At the moment, if the user uses the wrong convention the
configuration constraints are silently dropped.  Let's `assert`
instead so they at least know that their request isn't being
respected.
---
 pkgs/os-specific/linux/kernel/generic.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 5a39ef915000..7d07f12fdcd8 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -71,6 +71,9 @@
 
 assert stdenv.isLinux;
 
+assert args?extraStructuredConfig ->
+       throw "you passed extraStructuredConfig (nixos name) instead of structuredExtraConfig (nixpkgs name)";
+
 let
   # Dirty hack to make sure that `version` & `src` have
   # `<nixpkgs/pkgs/os-specific/linux/kernel/linux-x.y.nix>` as position
@@ -105,7 +108,10 @@ let
     + stdenv.hostPlatform.linux-kernel.extraConfig or "";
 
   structuredConfigFromPatches =
-        map ({extraStructuredConfig ? {}, ...}: {settings=extraStructuredConfig;}) kernelPatches;
+    map ({extraStructuredConfig ? {}, ...}@args:
+      assert args?structuredExtraConfig ->
+             throw "you passed structuredExtraConfig (nixpkgs name) instead of extraStructuredConfig (nixos name)";
+      {settings=extraStructuredConfig;}) kernelPatches;
 
   # appends kernel patches extraConfig
   kernelConfigFun = baseConfigStr:
