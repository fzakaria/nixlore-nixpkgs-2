From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engage: install shell completions
Date: Sat, 29 Jul 2023 23:18:59 +0000
Message-ID: <246090.rc1278460127@nixpkgs.nixlore.dev>
In-Reply-To: <246090.rc1278459123@nixpkgs.nixlore.dev>
References: <246090@nixpkgs.nixlore.dev> <246090.rc1278459123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246090#discussion_r1278460127
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/engage/default.nix b/pkgs/tools/misc/engage/default.nix
> @@ -1,4 +1,5 @@
>  { lib
> +, pkgs

```diff
--- a/pkgs/tools/misc/engage/default.nix
+++ b/pkgs/tools/misc/engage/default.nix
@@ -1,5 +1,4 @@
 { lib
-, pkgs
 , rustPlatform
 , fetchgit
 }:
@@ -20,7 +19,7 @@ rustPlatform.buildRustPackage {

   cargoHash = "sha256-+4uqC0VoBSmkS9hYC1lzWeJmK873slZT04TljHPE+Eo=";

-  nativeBuildInputs = with pkgs; [
+  nativeBuildInputs = [
     installShellFiles
   ];
```
gives me
```
$ nix shell .#engage
warning: Git tree '/home/charles/science/nix/nixpkgs' is dirty
error:
       … while evaluating a branch condition

         at /nix/store/mx1wcv20iqwcfchb8p6d4hhnhrg9jqhj-source/lib/customisation.nix:173:8:

          172|
          173|     in if missingArgs == [] then makeOverridable f allArgs else abort error;
             |        ^
          174|

       … while calling the 'attrNames' builtin

         at /nix/store/mx1wcv20iqwcfchb8p6d4hhnhrg9jqhj-source/lib/customisation.nix:133:21:

          132|       # wouldn't be passed to it
          133|       missingArgs = lib.attrNames
             |                     ^
          134|         # Filter out arguments that have a default value

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: undefined variable 'installShellFiles'

       at /nix/store/mx1wcv20iqwcfchb8p6d4hhnhrg9jqhj-source/pkgs/tools/misc/engage/default.nix:23:5:

           22|   nativeBuildInputs = [
           23|     installShellFiles
             |     ^
           24|   ];
```
