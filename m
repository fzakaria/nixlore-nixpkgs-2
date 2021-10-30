From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: replace password with passwordFile option
Date: Sat, 30 Oct 2021 08:30:01 +0000
Message-ID: <143705.rc739626149@nixpkgs.nixlore.dev>
In-Reply-To: <143705.rc739596182@nixpkgs.nixlore.dev>
References: <143705@nixpkgs.nixlore.dev> <143705.rc739596182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143705#discussion_r739626149
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
> @@ -184,26 +166,44 @@ with lib;
> [...]
> +        ${lib.optionalString (cfg.server != "") "server=${cfg.server}"}
> +        ${lib.optionalString (cfg.zone != "")   "zone=${cfg.zone}"}
> +        ssl=${boolToStr cfg.ssl}
> +        wildcard=YES
> +        ipv6=${boolToStr cfg.ipv6}
> +        quiet=${boolToStr cfg.quiet}
> +        verbose=${boolToStr cfg.verbose}
> +        ${cfg.extraConfig}

Good point, I updated the PR.
