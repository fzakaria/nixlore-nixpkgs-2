From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: use perl.withPackages when possible
Date: Sat, 27 Feb 2021 20:50:50 +0000
Message-ID: <114297.rc584189462@nixpkgs.nixlore.dev>
In-Reply-To: <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
References: <114297@nixpkgs.nixlore.dev> <114297.patch.61b7cab4811e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114297#discussion_r584189462
X-GitHub-Login: vobloeb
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

```suggestion
         --replace '${perl}' '${perl.withPackages (p: [ p.LWPProtocolHttps ])}'
```

the list is merely deps of LWPProtocolHttps
