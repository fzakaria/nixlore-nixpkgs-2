From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Expose more config.php options via Nix module
Date: Wed, 18 May 2022 19:25:08 +0000
Message-ID: <171220.rc876264930@nixpkgs.nixlore.dev>
In-Reply-To: <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev> <171220.patch.f7927f8ddb23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220#discussion_r876264930
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -374,6 +376,217 @@ in {
> [...]
> +          <link xlink:href="https://docs.nextcloud.com/server/stable/admin_manual/configuration_server/language_configuration.html">upstream documentation</link>.
> +        '';
> +      };
> +
> +      twofactorEnforcement = let
> +        twoFactorAuthUpstreamManualUrl = "https://docs.nextcloud.com/server/latest/admin_manual/configuration_user/two_factor-auth.html";
> +      in {
> +        enable = mkOption {

This one is somewhat dangerous: when enabling this straight from the beginning, `root` cannot authenticate because of the 2fa enforcement. This should be reflected here.
