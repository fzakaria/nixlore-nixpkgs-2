From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/nextcloud: add extraOptions and secretFile options
Date: Sun, 01 Aug 2021 18:49:37 +0000
Message-ID: <118093.rc680550528@nixpkgs.nixlore.dev>
In-Reply-To: <118093.rc672358249@nixpkgs.nixlore.dev>
References: <118093@nixpkgs.nixlore.dev> <118093.rc672358249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118093#discussion_r680550528
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -367,6 +369,33 @@ in {
> [...]
> +
> +    secretFile = mkOption {
> +      type = types.nullOr types.str;
> +      default = null;
> +      description = ''
> +        Secret options which will be appended to nextcloud's config.php file (written as JSON, in the same
> +        form as the <xref linkend="opt-services.nextcloud.extraOptions"/> option), for example
> +        '{"redis":{"password":"secret","timeout"=2}}'.

this should already work.

The "timeout"=2 bit was a mistake (it don't think it should hurt to set it here, though using a "=" for that is definitely wrong since it's not valid json); I've removed it.
