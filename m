From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: set g:loaded_python_provider = 0
Date: Wed, 05 May 2021 15:24:31 +0000
Message-ID: <121810.rc626668092@nixpkgs.nixlore.dev>
In-Reply-To: <121810.patch.b59604891120@nixpkgs.nixlore.dev>
References: <121810@nixpkgs.nixlore.dev> <121810.patch.b59604891120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121810#discussion_r626668092
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -73,7 +73,7 @@ let
>          let
>            binPath = lib.makeBinPath (lib.optionals withRuby [ rubyEnv ] ++ lib.optionals withNodeJs [ nodejs ]);
>  
> -          flags = lib.concatLists (lib.mapAttrsToList (
> +          flags = ["--cmd" "let g:loaded_python_provider=0"] ++ lib.concatLists (lib.mapAttrsToList (

better put `python = false;` back in hostprog_check_table
