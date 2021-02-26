From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Fri, 26 Feb 2021 17:47:34 +0000
Message-ID: <114297.rc583811747@nixpkgs.nixlore.dev>
In-Reply-To: <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev> <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#discussion_r583811747
X-GitHub-Login: 7c6f434c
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

Make sense / localised enough (to be honest, I am not sure I have ever tried to enable this functionality in runtime confg)
