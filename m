From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: 1.8.0 -> 1.9.0
Date: Sun, 04 Jun 2023 22:42:48 +0000
Message-ID: <207879.rc1217229595@nixpkgs.nixlore.dev>
In-Reply-To: <207879.rc1217177585@nixpkgs.nixlore.dev>
References: <207879@nixpkgs.nixlore.dev> <207879.rc1217177585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207879#discussion_r1217229595
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -137,12 +149,14 @@ buildPerlPackage rec {
> [...]
> -          git
> -          /* for InlineC */
> -          gnumake
> -          stdenv.cc.cc
> -        ]}
> +        wrapProgram $prog \
> +            --set NIX_CFLAGS_COMPILE_${stdenv.cc.suffixSalt} -I${lib.getDev libxcrypt}/include \
> +            --prefix PATH : ${lib.makeBinPath [

We have both styles in Nixpkgs.  (I've been writing Nix expressions this way for five years, and I learned to do it this way because this was how whatever code I was looking at at the time did it.)
