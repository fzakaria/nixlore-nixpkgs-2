From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Mon, 03 May 2021 13:37:23 +0000
Message-ID: <120010.rc625090902@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc624972474@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc624972474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r625090902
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

Oh, wow... I've tried this before, but completely misunderstood the purpose of `freeformType`; this makes so much more sense.
I'll get right back to making things better in a bit. Big thanks for the clarification!
