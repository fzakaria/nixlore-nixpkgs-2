From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 23:08:48 +0000
Message-ID: <221075.rc1134704715@nixpkgs.nixlore.dev>
In-Reply-To: <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1134704715
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,67 @@
> [...]
> +        then settingsFormat.generate "regreet.toml" cfg.settings
> +        else cfg.settings;
> +    };
> +
> +    systemd.tmpfiles.rules = let
> +      user = config.services.greetd.settings.default_session.user;
> +    in [
> +      "d /var/log/regreet 0755 ${user} ${user} - -"

Adding on to my comment in the main chain, `"d /var/log/regreet 0755 greeter ${user}"` should be more appropriate (I think). Not that it really matters, since public permissions are `xr-`.
