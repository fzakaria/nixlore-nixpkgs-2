From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Wed, 19 May 2021 02:57:51 +0000
Message-ID: <108055.rc634878919@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc633968596@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc633968596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r634878919
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, nettle
> +, readline
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pihole-ftl";
> +  version = "5.7";

I've fixed this with `CFLAGS` for now. It's been [fixed upstream](https://github.com/pi-hole/FTL/pull/1120) and this workaround should be removed when they cut a new release.
