From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraConfig
Date: Wed, 11 Nov 2020 11:50:27 +0000
Message-ID: <103323.rc521304325@nixpkgs.nixlore.dev>
In-Reply-To: <103323.rc520732740@nixpkgs.nixlore.dev>
References: <103323@nixpkgs.nixlore.dev> <103323.rc520732740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103323#discussion_r521304325
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -263,6 +263,14 @@ in {
> [...]
> +
> +      extraConfig = mkOption {
> +        type = types.nullOr types.lines;
> +        default = null;
> +        description = ''
> +          Extra text to append to nextcloud override config options.
> +        '';
> +      };

Not the most fun thing to do... but I agree `settings` would be a much better idea. See https://github.com/NixOS/nixpkgs/blob/896270d629efd47d14972e96f4fbb79fc9f45c80/nixos/modules/services/web-apps/limesurvey.nix#L23 for the least insane approach several people could come up with.
