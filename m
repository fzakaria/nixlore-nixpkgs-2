From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rustPlatform.bindgenHook: init
Date: Tue, 15 Feb 2022 08:42:47 +0000
Message-ID: <159899.rc806581345@nixpkgs.nixlore.dev>
In-Reply-To: <159899.patch.bedabfbcef92@nixpkgs.nixlore.dev>
References: <159899@nixpkgs.nixlore.dev> <159899.patch.bedabfbcef92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159899#discussion_r806581345
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -92,4 +92,13 @@ in {
>            rustBuildPlatform rustTargetPlatform rustTargetPlatformSpec;
>        };
>      } ./maturin-build-hook.sh) {};
> +
> +    rustBindgenHook = callPackage ({clang}: makeSetupHook {

```diff
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 33e2873504e..5e2f2b9cc67 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -4,6 +4,7 @@
 , diffutils
 , lib
 , makeSetupHook
+, clang
 , maturin
 , rust
 , rustc
@@ -93,7 +94,7 @@ in {
       };
     } ./maturin-build-hook.sh) {};
 
-    rustBindgenHook = callPackage ({clang}: makeSetupHook {
+    rustBindgenHook = callPackage ({ }: makeSetupHook {
       name = "rust-bindgen-hook";
       substitutions = {
         libclang = clang.cc.lib;

```
