From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Nextcloud: Add phpExtraExtensions
Date: Mon, 11 Jan 2021 21:04:51 +0000
Message-ID: <109035.rc555338992@nixpkgs.nixlore.dev>
In-Reply-To: <109035.rc555223718@nixpkgs.nixlore.dev>
References: <109035@nixpkgs.nixlore.dev> <109035.rc555223718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109035#discussion_r555338992
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -6,17 +6,13 @@ let
> [...]
> -            apcu redis memcached imagick
> -          ];
> -        extraConfig = phpOptionsStr;
> -      };
> +  phpPackage = pkgs.php74.buildEnv {
> +    extensions = { enabled, all }:
> +      enabled
> +      ++ (with all; [ apcu redis memcached imagick ]) # Necessary for vanilla nextcloud

My impression is that in this commit, the extension setting was changed from optionally adding the three caching extensions to always adding them: https://github.com/NixOS/nixpkgs/commit/ed20aae86c4538ce2d2bf35515bb660de9a02fb9#diff-80ddb2d38f0f6e01125ccb8683381d7be20be1df3dce01e5c200dd74f5173623

So probably the right way forward now is to make them optional again, since this is easy now.
