From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Fri, 11 Nov 2022 00:28:07 +0000
Message-ID: <198470.rc1019727779@nixpkgs.nixlore.dev>
In-Reply-To: <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev> <198470.patch.35b146ca31ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#discussion_r1019727779
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -80,6 +85,40 @@ in {
> [...]
> +      type = types.bool;
> +      default = versionOlder stateVersion "22.11";
> +      defaultText = literalExpression "versionOlder system.stateVersion \"22.11\"";
> +      description = lib.mdDoc ''
> +        This option enables using the OpenSSL PHP extension linked against OpenSSL 1.1
> +        rather than latest OpenSSL (≥ 3), this is not recommended unless you need
> +        it for server-side encryption (SSE). SSE uses the legacy RC4 cipher which is
> +        considered broken for several years now.

If you want, you can mention [RFC7465](https://datatracker.ietf.org/doc/html/rfc7465) for RC4 deprecation.
