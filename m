From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] engage: install shell completions
Date: Sat, 29 Jul 2023 23:22:15 +0000
Message-ID: <246090.rc1278461880@nixpkgs.nixlore.dev>
In-Reply-To: <246090.rc1278459123@nixpkgs.nixlore.dev>
References: <246090@nixpkgs.nixlore.dev> <246090.rc1278459123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246090#discussion_r1278461880
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/engage/default.nix b/pkgs/tools/misc/engage/default.nix
> @@ -1,4 +1,5 @@
>  { lib
> +, pkgs

Oh, because it's supposed to be

```diff
--- a/pkgs/tools/misc/engage/default.nix
+++ b/pkgs/tools/misc/engage/default.nix
@@ -1,5 +1,5 @@
 { lib
-, pkgs
+, installShellFiles
 , rustPlatform
 , fetchgit
 }:
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage {

   cargoHash = "sha256-+4uqC0VoBSmkS9hYC1lzWeJmK873slZT04TljHPE+Eo=";

-  nativeBuildInputs = with pkgs; [
+  nativeBuildInputs = [
     installShellFiles
   ];
```
