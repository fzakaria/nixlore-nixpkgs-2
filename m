From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Sun, 10 Dec 2023 15:56:17 +0000
Message-ID: <189277.rc1421774773@nixpkgs.nixlore.dev>
In-Reply-To: <189277.rc1421764293@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev> <189277.rc1421764293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#discussion_r1421774773
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -439,7 +440,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional withPam pam
>      ++ lib.optional withPCRE2 pcre2
>      ++ lib.optional withSelinux libselinux
> -    ++ lib.optional withRemote libmicrohttpd
> +    ++ lib.optionals withRemote [ libmicrohttpd gnutls ]

Not sure I understand - this is behind `withRemote` already - I only checked that it doesn't start linking more systemd components against gnutls and documented my findings (that it doesn't).
