From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 11 Apr 2023 06:32:43 +0000
Message-ID: <225051.rc1162357502@nixpkgs.nixlore.dev>
In-Reply-To: <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev> <225051.patch.eed069a5bc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#discussion_r1162357502
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -202,9 +281,13 @@ let
> [...]
>  
> -    buildPhase = args.buildPhase or (''
> +    buildPhase = previousAttrs.buildPhase or (lib.warnIf (previousAttrs.buildFlags or "" != "" || previousAttrs.buildFlgsArray or "" != "") ''
>        runHook preBuild
>  
> +      `budFlags` and `buildFlgsArray` is used internally by `goBuild`, the `buildPhase` implementation of `buildGoModule`.
> +      Use `ldflag` and `tags` instead, or
> +      specify the buildPhase if you don't want buildGoModule to handle the buildPhase.

This shouldn't be included in this PR.

```suggestion

```
