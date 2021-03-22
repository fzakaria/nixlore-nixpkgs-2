From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot: init (firmwareOdroidC2/C4, ubootOdroidC4) Hardkernel's Odroid C4 and Odroid C2 board support, drop Armbian dependency
Date: Mon, 22 Mar 2021 08:08:38 +0000
Message-ID: <101454.rc598495989@nixpkgs.nixlore.dev>
In-Reply-To: <101454.rc598365014@nixpkgs.nixlore.dev>
References: <101454@nixpkgs.nixlore.dev> <101454.rc598365014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101454#discussion_r598495989
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/meson64-tools/default.nix b/pkgs/misc/meson64-tools/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "angerman";
> +    repo = pname;
> +    rev = "a2d57d11fd8b4242b903c10dca9d25f7f99d8ff0";
> +    sha256 = "1487cr7sv34yry8f0chaj6s2g3736dzq0aqw239ahdy30yg7hb2v";
> +  };
> +
> +  buildInputs = with buildPackages; [ openssl bison yacc flex bc python3 python2 ];

@SuperSandro2000, I did simple `s/python2/python/g` here. python2 roots from mbedtls dependency, and there are no bits of python that wouldn't work in python3. tested (tm).
