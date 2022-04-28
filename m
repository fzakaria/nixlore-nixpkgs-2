From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init harec and hare
Date: Thu, 28 Apr 2022 14:11:14 +0000
Message-ID: <170569.rc860940864@nixpkgs.nixlore.dev>
In-Reply-To: <170569.rc859830540@nixpkgs.nixlore.dev>
References: <170569@nixpkgs.nixlore.dev> <170569.rc859830540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170569#discussion_r860940864
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/hare.nix b/pkgs/development/compilers/hare/hare.nix
> @@ -0,0 +1,46 @@
> [...]
> +    sha256 = "1z1ryqkg4vswzbnabw2nk7bdl1jjlz3jfqw8h3nylc5mr2zh3chx";
> +  };
> +
> +  configurePhase = ''
> +    cp config.example.mk config.mk
> +    sed -e "s|^PREFIX = .*|PREFIX = $out|" \
> +        -e "s|^LOCALSRCDIR = .*|LOCALSRCDIR = $out/local/src/hare|" \
> +        -i config.mk

Thank you, that does indeed make it cleaner.
