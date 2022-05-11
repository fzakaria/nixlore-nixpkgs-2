From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] env-lscolors: init at unstable-2021-07-27
Date: Wed, 11 May 2022 21:53:32 +0000
Message-ID: <148145.rc870784367@nixpkgs.nixlore.dev>
In-Reply-To: <148145.rc870741233@nixpkgs.nixlore.dev>
References: <148145@nixpkgs.nixlore.dev> <148145.rc870741233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148145#discussion_r870784367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/env-lscolors/default.nix b/pkgs/tools/misc/env-lscolors/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # where to put result.
> +  #
> +  # Dircolors can output scripts source-able by different shells, but
> +  # including them all is redundant and wastes output size; blessing one
> +  # particular shell will make users of rest unhappy.
> +  #
> +  # Here is compromise: value of the variable is put into file, and user is
> +  # expected to do something like LS_COLORS=$(cat ...). This is also

> There are a lot of different shells around.

we can start with bash and if someone needs another symlink it can be added later one.

> Actually, if you are on 8-color terminal, you definitely don't want to get it included automatically.

I don't think that is an actual real world issue you would be facing when you actively installed this package. I can't even name you a terminal which only support 8 colors. And worst case the colors fall back which is still usable.
