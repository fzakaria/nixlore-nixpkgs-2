From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Thu, 20 Aug 2020 01:56:10 +0000
Message-ID: <95542.c676850198@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-676850198
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is great, first of all. Really excited.

The specific thing I was talking about is a bit different, but I think will readily combine with this. I startied writing some code to explain what I mean:
```diff
diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index d08b63dd643..32102b03be4 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -13,14 +13,36 @@
 , llvmPackages_5
 , pkgsBuildTarget, pkgsBuildBuild
 }: rec {
-  toRustTarget = platform: with platform.parsed; let
-    cpu_ = {
-      "armv7a" = "armv7";
-      "armv7l" = "armv7";
-      "armv6l" = "arm";
-    }.${cpu.name} or platform.rustc.arch or cpu.name;
-  in platform.rustc.config
-    or "${cpu_}-${vendor.name}-${kernel.name}${lib.optionalString (abi.name != "unknown") "-${abi.name}"}";
+  _rustTargetJson = platform:
+    builtins.removeAttrs (platform.rustc or {}) [ "name" ];
+
+  _toRustTargetJsonOpt = platform: let
+      targetJson = _rustTargetJson platform;
+      targetFileJsonContents = builtins.toJSON targetJson;
+      targetFileName = (platform.rustc.name or (builtins.hash "sha256" targetFileJsonContents)) + ".json";
+    in
+      if targetJson == {}
+      then null
+      else [ targetFileName targetFileJsonContents ];
+
+  toRustTarget = platform: let
+    noJsonDefaultTargetName = with platform.parsed; let
+      cpu_ = {
+        "armv7a" = "armv7";
+        "armv7l" = "armv7";
+        "armv6l" = "arm";
+      }.${cpu.name} or platform.rustc.arch or cpu.name;
+    in platform.rustc.config
+      or "${cpu_}-${vendor.name}-${kernel.name}${lib.optionalString (abi.name != "unknown") "-${abi.name}"}";
+    jsonAndNameOpt = _toRustTargetJsonOpt platform;
+  in
+    if jsonAndNameOpt == null
+    then noJsonDefaultTargetName
+    else builtins.head jsonAndNameOpt;
+
+  # Don't builtins.readFile this, else eval depends on derivation building
+  # which sadly is not allowed for nixpkgs.
+  toRustTargetTomlFileOpt = platform: ... (_toRustTargetJsonOpt platform) ...;
 
   makeRustPlatform = { rustc, cargo, ... }: rec {
     rust = {
```
So fill in `toRustTargetTomlFileOpt` with what you've got, following the comment, and then use this back in the other file.

Hopefully with https://github.com/NixOS/nix/issues/3929 we can stop worrying about `builtins.readFile` and get rid of the heredoc, but I'm afraid that what you've got so far is largely unavoidable.

I suppose there is one alternative: keep everything in nix until you do one big `toToml` for *everything*. You can try that if you like, but I don't much care either way.
