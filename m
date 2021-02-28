From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Sun, 28 Feb 2021 09:14:10 +0000
Message-ID: <114297.rc584264231@nixpkgs.nixlore.dev>
In-Reply-To: <114297.rc584189462@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev> <114297.rc584189462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#discussion_r584264231
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/xscreensaver/default.nix b/pkgs/misc/screensavers/xscreensaver/default.nix
> @@ -38,11 +38,13 @@ stdenv.mkDerivation rec {
> [...]
> -              ]}"
> +
> +      substituteInPlace $out/bin/xscreensaver-getimage-file \
> +        --replace '${perl}' '${perl.withPackages (p: with p;
> +          [ EncodeLocale HTTPDate HTTPMessage IOSocketSSL
> +            LWP LWPProtocolHttps MozillaCA NetHTTP
> +            NetSSLeay TryTiny URI
> +          ])}'

Thank you, fixed.
