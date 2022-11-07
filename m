From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Mon, 07 Nov 2022 13:43:11 +0000
Message-ID: <198470.rc1015438425@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1014872143@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1014872143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1015438425
X-GitHub-Login: RaitoBezarius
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

I added the suggested workaround as a separate commit, if we do take the decision to keep it, I squash, otherwise, I drop.
