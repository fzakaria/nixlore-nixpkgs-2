From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sun, 06 Nov 2022 22:37:38 +0000
Message-ID: <198470.rc1014904689@nixpkgs.nixlore.dev>
In-Reply-To: <198470.rc1014872143@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.rc1014872143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1014904689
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

I'm not sure if that's a good idea: IMHO we should only keep openssl_1_1 for Nextcloud whenever people are using SSE. I'd prefer to add a changelog entry informing the user about this breaking change (a brief description is sufficient, it can link to this option for more context, cc @RaitoBezarius )
