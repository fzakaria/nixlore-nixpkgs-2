From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Mon, 07 Nov 2022 22:33:51 +0000
Message-ID: <198470.rc1015965151@nixpkgs.nixlore.dev>
In-Reply-To: <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1015965151
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -80,6 +85,37 @@ in {
>  
>    options.services.nextcloud = {
>      enable = mkEnableOption (lib.mdDoc "nextcloud");
> +
> +    enableBrokenCiphersForSSE = mkOption {
> +      type = types.bool;
> +      # Workaround can be removed at backport-time for 22.11.
> +      default = !(versionOlder stateVersion "22.11");

Please add `defaultText` here: otherwise building the manual depends on actual system config (even though it's not too much of an issue since stateVersion rarely changes).
