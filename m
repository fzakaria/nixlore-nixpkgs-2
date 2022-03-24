From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim wrapper improvements
Date: Thu, 24 Mar 2022 08:57:56 +0000
Message-ID: <164994.rc834065952@nixpkgs.nixlore.dev>
In-Reply-To: <164994.rc833945104@nixpkgs.nixlore.dev>
References: <164994@nixpkgs.nixlore.dev> <164994.rc833945104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164994#discussion_r834065952
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -404,64 +405,81 @@ rec {
> [...]
> +          paths = [ (lib.lowPrio vim) bin ];
> +        });
>  
>      override = f: makeCustomizable (vim.override f);
>      overrideAttrs = f: makeCustomizable (vim.overrideAttrs f);
>    };
>  
> +  vimWithRC = throw "vimWithRC is deprecated, please use vim.customize instead";

The problem is that `vimWithRC` takes `vimExecutable` and `gvimExecutable` paths instead of a vim derivation, so we'd have to make a dummy derivation with just `/bin/{,g}vim -> {,g}vimExecutable` and call `makeCustomizable` on it.

I think most use cases use vim and gvim from the same `vim` derivation, so I'd prefer letting people do the transition to `vim.customize` themself. I don't think it's likely that anyone outside of nixpkgs uses that function though as it's not documented.

You're right that the current error is nonsense though. And yes, release notes for this PR are probably a good idea.
