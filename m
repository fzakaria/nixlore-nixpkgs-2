From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Sat, 12 Aug 2023 12:06:16 +0000
Message-ID: <246447.rc1292254843@nixpkgs.nixlore.dev>
In-Reply-To: <246447.rc1292130180@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev> <246447.rc1292130180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#discussion_r1292254843
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -171,6 +187,17 @@ in
> [...]
> +    hmacKeyFile = lib.mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = lib.mdDoc ''
> +        A path to a file containing the `hmac_key`. If `null`, a key will be generated automatically on first
> +        start.
> +
> +        It overrides any `hmac_key` specified in {option}`services.invidious.settings`.

I've changed the module to use this order now, keeping the `database.passwordFile` in between `settings` and `extraSettingsFile`.
