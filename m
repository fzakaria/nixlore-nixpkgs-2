From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Sat, 04 Jun 2022 12:56:22 +0000
Message-ID: <162808.rc889527837@nixpkgs.nixlore.dev>
In-Reply-To: <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev> <162808.patch.1dabedae3e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#discussion_r889527837
X-GitHub-Login: mweinelt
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

```suggestion
    # Generate config for schleuder-cli, so that we it  can talk to the Schleuder API
    systemd.tmpfiles.rules = let cliconfig = pkgs.runCommand "schleuder-cli.yml"
```

Maybe go for `programs.schleuder-cli` instead.
