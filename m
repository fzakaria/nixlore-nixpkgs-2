From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Expose more config.php options via Nix module
Date: Wed, 11 May 2022 17:14:58 +0000
Message-ID: <171220.rc870562942@nixpkgs.nixlore.dev>
In-Reply-To: <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev> <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220#discussion_r870562942
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -374,6 +381,222 @@ in {
> [...]
> +          <link xlink:href="https://docs.nextcloud.com/server/stable/admin_manual/configuration_server/language_configuration.html">upstream documentation</link>.
> +        '';
> +      };
> +
> +      twofactorEnforced = let
> +        twoFactorAuthUpstreamManualUrl = "https://docs.nextcloud.com/server/latest/admin_manual/configuration_user/two_factor-auth.html";
> +      in {
> +        enabled = mkOption {

Perhaps a better name for this option would be `twofactorEnforcement.enable`, alternatively `twofactor.enforce`.
