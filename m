From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Wed, 26 Jan 2022 18:01:27 +0000
Message-ID: <156510.rc792904057@nixpkgs.nixlore.dev>
In-Reply-To: <156510.patch.366c3b40c284@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev> <156510.patch.366c3b40c284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#discussion_r792904057
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -122,8 +123,21 @@ let
> [...]
> +      # override ENGINESDIR so the bin output doesn't end up with an
> +      # reference to the lib output.
> +      "ENGINESDIR=/"
> +    ];
> +
>      enableParallelBuilding = true;
>  
> +    preInstall = ''

Should this be also conditional on `static`?
