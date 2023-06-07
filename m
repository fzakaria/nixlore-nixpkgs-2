From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs refactor - Round II
Date: Wed, 07 Jun 2023 15:53:11 +0000
Message-ID: <235859.rc1221837416@nixpkgs.nixlore.dev>
In-Reply-To: <235859.patch.e5e43e6beb41@nixpkgs.nixlore.dev>
References: <235859@nixpkgs.nixlore.dev> <235859.patch.e5e43e6beb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235859#discussion_r1221837416
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -74,7 +72,11 @@
>  , WebKit
>  
>  # Boolean flags
> -, nativeComp ? true
> +, nativeComp ? null
> +, withNativeCompilation ?
> +  if nativeComp != null
> +  then lib.warn "nativeComp option is deprecated and will be removed in the future; use withNativeCompilation instead"

I don't think that works. `warn` takes two args.

```suggestion
  then lib.warn "nativeComp option is deprecated and will be removed in the future; use withNativeCompilation instead" nativeComp
```
