From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Mon, 03 May 2021 11:45:29 +0000
Message-ID: <120010.rc625031481@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc624972474@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc624972474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r625031481
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,303 @@
> [...]
> +
> +  settings = format.generate "settings.toml" cfg.settings;
> +
> +  configFile = pkgs.writeText "config.toml" ''
> +    ${fileContents settings}
> +
> +    ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
> +  '';

I tried my best to avoid doing what I did in the end, but couldn't manage to completely stick with the structural `settings` pattern. As this took me much longer than expected, I decided to — before wasting even more time — just create the PR and see what people say.

The main issue I had was making options _completely_ optional, which I was told should be done with `types.nullOr types.<expected type>`. This was impossible due to the apparent nature of the TOML formatter which doesn't accept null-values, but also seems to need a declared value for every defined option (either a default value or one set by the user, but it _has_ to be there).
I think there were some more issues that I can't accurately remember at the moment; they'll probably come up eventually.

There most likely is a very simple way to do this that I just couldn't figure out.
I did try asking around on Discord, but didn't really manage to get an answer.

tl;dr - I thought if I couldn't completely manage this myself, I could at least spark a fire and get the nixos/sozu train going.
