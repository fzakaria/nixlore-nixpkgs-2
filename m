From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sat, 28 Nov 2020 21:09:38 +0000
Message-ID: <104457.rc532107028@nixpkgs.nixlore.dev>
In-Reply-To: <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.patch.c646d375d3a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r532107028
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,569 @@
> [...]
> +    };
> +    users = {
> +      users.public-inbox = {
> +        # Use runCommand instead of linkFarm,
> +        # because Postfix rejects .forward if it's a symlink.
> +        home = pkgs.runCommand "public-inbox-home" {} (''
> +          install -D -p ${environment.PI_CONFIG} $out/.public-inbox/config
> +          ln -s ${stateDir}/emergency $out/.public-inbox/emergency

I don't think the `home` option is intended to be used for such ever-changing stateless values. Is it necessary to populate the home directory? Or is there perhaps a command line option where this directory could be passed instead?
