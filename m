From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Wed, 19 Aug 2020 00:40:31 +0000
Message-ID: <92621.rc472569387@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc459122683@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc459122683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r472569387
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    users.users = optionalAttrs (cfg.user == "navidrome") ({
> +      navidrome = {
> +        description = "Navidrome service user";
> +        name = cfg.user;
> +        group = cfg.group;
> +        home = dataFolder;
> +        createHome = true;

I think the nixos manual assumes people are **very** familiar with `systemd` and `systemd` conventions... maybe it shouldn't be.

If you include `systemd.services.navidrome.serviceConfig.StateDirectory = "navidrome";` as part of this module then `systemd` will ensure `/var/lib/navidrome` exists and is owned by `cfg.user:cfg.group` with appropriate permissions **every** time this service starts. Using `users.users.<name>.createHome` will only make sure the folder exists when you run `nixos-rebuild switch` (etc...), so not as good already. Overall it is just "better" to use `StateDirectory` if you want to create `/var/lib/$folder` for a `systemd` service.
