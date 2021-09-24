From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix default pager environment
Date: Fri, 24 Sep 2021 22:07:53 +0000
Message-ID: <128916.rc715927993@nixpkgs.nixlore.dev>
In-Reply-To: <128916.rc663989291@nixpkgs.nixlore.dev>
References: <128916@nixpkgs.nixlore.dev> <128916.rc663989291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128916#discussion_r715927993
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -18,7 +18,8 @@ in
>  
>      environment.variables =
>        { NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
> -        PAGER = mkDefault "less -R";
> +        PAGER = mkDefault "less";
> +        LESS = mkDefault "-R";

I definitely found this to cause a disconcerting change in `git`'s behaviour.  Without `-F` and `-X`, git commands produce much more of an interruption to the flow of my terminal.  There's no way to get the output of multiple git commands on the screen at once, or look at the output of a git command right above/below the output of some other shell command, etc. etc.

[This excellent SO post](https://unix.stackexchange.com/questions/469360/less-performs-differently-when-invoked-from-bash-and-from-git) points to the documentation for the `core.pager` config key, which says:

> When the LESS environment variable is unset, Git sets it to FRX (if LESS environment variable is set, Git does not change it at all).

What we need here is a way to specify a lower-priority default value for the `LESS` environment variable.  Fortunately, `lesskey` seems to be exactly that.  I think if we used the [`programs.less.envVariables`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/less.nix#L82) option to set `LESS=-R`, then programs like `dmesg` that just launch `less` with no args will get the `-R` option, while `git` will still set `LESS` to its preferred value.

I haven't tried this out yet but hope to in the next couple of days.
