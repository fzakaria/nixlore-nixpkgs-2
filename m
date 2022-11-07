From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Mon, 07 Nov 2022 10:03:39 +0000
Message-ID: <198470.rc1015225550@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1014872143@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1014872143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1015225550
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -80,6 +85,35 @@ in {
>  
>    options.services.nextcloud = {
>      enable = mkEnableOption (lib.mdDoc "nextcloud");
> +
> +    enableBrokenCiphersForSSE = mkOption {
> +      type = types.bool;
> +      default = false;

So... the case you describe should only happen when
* ignoring release-notes on an OS upgrade
* not making a snapshot or sth similar on an OS upgrade

and I'd argue that this is the administrator's problem then.

OTOH... I'm not sure if I'm too harsh here. Would love to hear some more opinions on this (cc @mweinelt @dasJ, also @winterqt wdyt?)
