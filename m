From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim wrapper improvements
Date: Thu, 24 Mar 2022 06:07:32 +0000
Message-ID: <164994.rc833945104@nixpkgs.nixlore.dev>
In-Reply-To: <164994.patch.7ab1fd262ffa@nixpkgs.nixlore.dev>
References: <164994@nixpkgs.nixlore.dev> <164994.patch.7ab1fd262ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164994#discussion_r833945104
X-GitHub-Login: 7c6f434c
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

Maybe `lib.warn` and invoke `vim.customize` with the passed arguments? Maybe also warn which of them are to be removed.

Otherwise it is not deprecated, it is removed (and maybe needs release notes)…
