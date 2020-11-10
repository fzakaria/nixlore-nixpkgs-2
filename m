From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraConfig
Date: Tue, 10 Nov 2020 17:16:31 +0000
Message-ID: <103323.rc520732740@nixpkgs.nixlore.dev>
In-Reply-To: <103323.patch.6cc7c3823883@nixpkgs.nixlore.dev>
References: <103323@nixpkgs.nixlore.dev> <103323.patch.6cc7c3823883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103323#discussion_r520732740
X-GitHub-Login: Ma27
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

I'm wondering if a `settings` option as described in NixOS/rfcs#42 would make sense here: otherwise people would accidentally override things, with such an approach, override and merging could be implemented in a better way.
