From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] better lxd support
Date: Sat, 05 Jun 2021 00:59:13 +0000
Message-ID: <120965.rc645918508@nixpkgs.nixlore.dev>
In-Reply-To: <120965.rc622078787@nixpkgs.nixlore.dev>
References: <120965@nixpkgs.nixlore.dev> <120965.rc622078787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120965#discussion_r645918508
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/lxd/lxd-image.nix b/nixos/maintainers/scripts/lxd/lxd-image.nix
> @@ -0,0 +1,34 @@
> [...]
> +  system.activationScripts.config = ''
> +    if [ ! -e /etc/nixos/configuration.nix ]; then
> +      mkdir -p /etc/nixos
> +      cat ${./lxd-image-inner.nix} > /etc/nixos/configuration.nix
> +    fi
> +  '';
> +
> +  # Make lxc exec work properly

Please note that while /bin/sh is indeed a symlink to bash, bash was programmed to behave like sh when argv[0] is sh (when the link is called "sh"). Meaning it will only ever have the features posix sh has enabled, unless it gets called as /bin/bash (or literally anything that is not sh). If it doesn't load the profile then that is a problem.

Ofc if you know of a way to get sh to load the profile in this particular circumstance I'm all ears. Just without $PATH set correctly the shell isn't exactly useful

(Setting -l or any other flag is not really a solution, it should be so when the user runs "lxc exec CONTAINER" it opens the shell and it works)
