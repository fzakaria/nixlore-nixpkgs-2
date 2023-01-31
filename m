From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cinnamon.cinnamon-common: various changes
Date: Tue, 31 Jan 2023 15:24:28 +0000
Message-ID: <213561.rc1092091440@nixpkgs.nixlore.dev>
In-Reply-To: <213561.rc1092007784@nixpkgs.nixlore.dev>
References: <213561@nixpkgs.nixlore.dev> <213561.rc1092007784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213561#discussion_r1092091440
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
> @@ -52,6 +53,23 @@
> [...]
>  
> +let
> +  pythonEnv = python3.withPackages (pp: with pp; [
> +    dbus-python
> +    setproctitle
> +    pygobject3
> +    pycairo
> +    python3.pkgs.xapp # The scope prefix is required

Yes, I tested this on [one of the PRs](https://github.com/NixOS/nixpkgs/pull/189824#discussion_r962701929) before, you may find changing one to another causes a rebuild. We have both `cinnamon.xapp` and `python3.pkgs.xapp`, they are different package but are both needed here and we have `xapp` as one of the args (for `cinnamon.xapp`) and looks like the arg will have higher priority if we just use `xapp` here. I am unfortunately not able to explain the reason :-(

I wonder if we should just rename `python3.pkgs.xapp` to `python3.pkgs.python-xapp` according to upstream's [meson project name](https://github.com/linuxmint/python3-xapp/blob/master/meson.build#L1).
