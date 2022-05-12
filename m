From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] env-lscolors: init at unstable-2021-07-27
Date: Thu, 12 May 2022 01:22:27 +0000
Message-ID: <148145.rc870872018@nixpkgs.nixlore.dev>
In-Reply-To: <148145.rc870741233@nixpkgs.nixlore.dev>
References: <148145@nixpkgs.nixlore.dev> <148145.rc870741233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148145#discussion_r870872018
X-GitHub-Login: KAction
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

No. 256 colors theme looks horrible on linux (real Ctrl-Alt-F1 terminal). Plus, it is just wrong. If you  `nix-env -iA ssh-agent` it does not mean you want ssh-agent now start automatically on every graphical and console login.

What I can do is define following function:
```
lscolors_init() {
    export LS_COLORS=`cat @out@/share/lscolors/LS_COLORS`
}
```
and have user to call it when and if he deems it necessary.
