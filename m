From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: backport zlib-1.3 support
Date: Sat, 19 Aug 2023 16:29:08 +0000
Message-ID: <250184.rc1299218063@nixpkgs.nixlore.dev>
In-Reply-To: <250184.rc1299209520@nixpkgs.nixlore.dev>
References: <250184@nixpkgs.nixlore.dev> <250184.rc1299209520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250184#discussion_r1299218063
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -45,10 +45,14 @@ stdenv.mkDerivation {
> [...]
>      ''
> +      # On Hydra this makes installation fail (sometimes?),
> +      # and nix store doesn't allow such fancy permission bits anyway.
>        substituteInPlace Makefile.in --replace '$(INSTALL) -m 4711' '$(INSTALL) -m 0711'
> +
> +      # Apply zlib-1.3 fix:
> +      #   https://github.com/openssh/openssh-portable/commit/cb4ed12ffc332d1f72d054ed92655b5f1c38f621
> +      substituteInPlace configure --replace 'if (n != 3 && n != 4)' 'if (n < 1)'

I was on the fence thinking of using `autoreconfHook` or not for a small change. I can see why a raw replacement is confusing. Switched to `autoreconfHook`.
