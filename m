From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 00:25:12 +0000
Message-ID: <108625.rc553032296@nixpkgs.nixlore.dev>
In-Reply-To: <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev> <108625.patch.36156bab1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#discussion_r553032296
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -113,22 +148,42 @@ in {
> [...]
> +        brightness-day=${toString cfg.brightness.day}
> +        brightness-night=${toString cfg.brightness.night}
> +        gamma-day=${toString cfg.gamma.day}
> +        gamma-night=${toString cfg.gamma.night}
> +
> +        ${cfg.extraOptions}
> +
> +        ${locationString}

Probably there is a better way to do it where it wouldn't leave blank spaces if the option is blank, but anyway this doesn't affect the result so I didn't really bother.
