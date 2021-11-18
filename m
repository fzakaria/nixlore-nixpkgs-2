From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autosuggestions: add config to control whether suggestions are asynchronous
Date: Thu, 18 Nov 2021 11:00:18 +0000
Message-ID: <142839.rc752130363@nixpkgs.nixlore.dev>
In-Reply-To: <142839.patch.b897f5fe7045@nixpkgs.nixlore.dev>
References: <142839@nixpkgs.nixlore.dev> <142839.patch.b897f5fe7045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142839#discussion_r752130363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh-autosuggestions.nix b/nixos/modules/programs/zsh/zsh-autosuggestions.nix
> @@ -56,6 +63,7 @@ in
>  
>        export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="${cfg.highlightStyle}"
>        export ZSH_AUTOSUGGEST_STRATEGY=("${cfg.strategy}")
> +      ${if !cfg.async then "unset ZSH_AUTOSUGGEST_USE_ASYNC" else ""}

```suggestion
      ${lib.optionalString !cfg.async "unset ZSH_AUTOSUGGEST_USE_ASYNC"}
```
we have a convivence function for this
