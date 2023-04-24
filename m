From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/kernel/generic.nix: assert if constraints would be ignored
Date: Mon, 24 Apr 2023 19:06:29 +0000
Message-ID: <227999.patch.8d82d5123d7e@nixpkgs.nixlore.dev>
In-Reply-To: <227999@nixpkgs.nixlore.dev>
References: <227999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227999/commits/8d82d5123d7e682a73ff3422c7f4dec91df9d757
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
respected.  We can try to harmonize the naming later.
---
 pkgs/os-specific/linux/kernel/generic.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 5a39ef915000..dd8298e8dda0 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -71,7 +71,11 @@
 
 assert stdenv.isLinux;
 
+assert args?extraStructuredConfig ->
+       throw "you passed extraStructuredConfig (nixos name) instead of structuredExtraConfig (nixpkgs name)";
+
 let
+
   # Dirty hack to make sure that `version` & `src` have
   # `<nixpkgs/pkgs/os-specific/linux/kernel/linux-x.y.nix>` as position
   # when using `builtins.unsafeGetAttrPos`.
@@ -105,7 +109,10 @@ let
     + stdenv.hostPlatform.linux-kernel.extraConfig or "";
 
   structuredConfigFromPatches =
-        map ({extraStructuredConfig ? {}, ...}: {settings=extraStructuredConfig;}) kernelPatches;
+    map ({extraStructuredConfig ? {}, ...}@args:
+      assert args?structuredExtraConfig ->
+             throw "you passed structuredExtraConfig (nixpkgs name) instead of extraStructuredConfig (nixos name)";
+      {settings=extraStructuredConfig;}) kernelPatches;
 
   # appends kernel patches extraConfig
   kernelConfigFun = baseConfigStr:
