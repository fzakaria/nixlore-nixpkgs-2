From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tideways-daemon: init at 1.8.28
Date: Mon, 15 May 2023 20:05:19 +0000
Message-ID: <232079.rc1194309860@nixpkgs.nixlore.dev>
In-Reply-To: <232079.patch.7d426a54a109@nixpkgs.nixlore.dev>
References: <232079@nixpkgs.nixlore.dev> <232079.patch.7d426a54a109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232079#discussion_r1194309860
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/tideways/php-probe.nix b/pkgs/development/tools/misc/tideways/php-probe.nix
> @@ -0,0 +1,59 @@
> [...]
> +let
> +  soFile = {
> +    "8.0" = "tideways-php-8.0.so";
> +    "8.1" = "tideways-php-8.1.so";
> +    "8.2" = "tideways-php-8.2.so";
> +  }.${lib.versions.majorMinor php.version} or (throw "Unsupported PHP version.");
> +in
> +stdenvNoCC.mkDerivation rec {

Do you think it would be possible implement the [finalAttrs pattern](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) here?
