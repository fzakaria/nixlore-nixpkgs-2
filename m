From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Wed, 31 Mar 2021 11:14:58 +0000
Message-ID: <118093.rc604807268@nixpkgs.nixlore.dev>
In-Reply-To: <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.patch.3fbc2a433d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r604807268
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -367,6 +367,32 @@ in {
> [...]
> +    };
> +
> +    secretFile = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      description = ''
> +        Secret options which will be appended to nextcloud's config.php file (written as JSON, in the same
> +        form as the `extraOptions` option), for example '{"redis":{"password":"secret","timeout"=2}}'.

Rather than `extraOptions`, I'd suggest `<xref linkend="opt-services.nextcloud.extraOptions"/>`.
