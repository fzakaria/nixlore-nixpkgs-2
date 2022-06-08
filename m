From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Wed, 08 Jun 2022 13:05:37 +0000
Message-ID: <162808.rc892337688@nixpkgs.nixlore.dev>
In-Reply-To: <162808.rc889527837@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.rc889527837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r892337688
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/schleuder.nix b/nixos/tests/schleuder.nix
> @@ -0,0 +1,96 @@
> [...]
> +      '';
> +    };
> +
> +    networking.extraHosts = ''
> +      127.0.0.1 ${domain}
> +    '';
> +
> +    systemd.tmpfiles.rules = let cliconfig = pkgs.runCommand "schleuder-cli.yml"

Since this is a per-user config and won't look for a systemwide path, I'm not sure this is a good idea.
