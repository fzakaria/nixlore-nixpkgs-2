From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvimpager: 0.9 -> 0.10
Date: Mon, 07 Jun 2021 00:47:41 +0000
Message-ID: <126027.rc646213089@nixpkgs.nixlore.dev>
In-Reply-To: <126027.rc646212735@nixpkgs.nixlore.dev>
References: <126027@nixpkgs.nixlore.dev> <126027.rc646212735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126027#discussion_r646213089
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -1,31 +1,32 @@
> [...]
>  
>    makeFlags = [ "PREFIX=$(out)" ];
> -  buildFlags = [ "nvimpager.configured" ];
> +  buildFlags = [ "nvimpager.configured" "nvimpager.1" ];
>    preBuild = ''
>      patchShebangs nvimpager
>      substituteInPlace nvimpager --replace ':-nvim' ':-${neovim}/bin/nvim'
> +    substituteInPlace makefile --replace '$(shell git log -1 --no-show-signature --pretty="%ct")' 1623019602

That number is the output of the shell command that it replaces. The makefile assumes that it is run in a git checkout and inspects the last commit date. That is the unix timestamp of the commit.
