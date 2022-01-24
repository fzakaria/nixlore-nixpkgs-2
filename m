From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Mon, 24 Jan 2022 14:16:34 +0000
Message-ID: <156510.rc790785377@nixpkgs.nixlore.dev>
In-Reply-To: <156510.patch.366c3b40c284@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev> <156510.patch.366c3b40c284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#discussion_r790785377
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -122,6 +123,19 @@ let
> [...]
> +      # reference to the lib output.
> +      "ENGINESDIR=/"
> +    ];
> +
> +    installFlags = lib.optionals static [
> +      # Build system wants to be able to create the engines directory
> +      # even though nothing will get installed to it.
> +      "ENGINESDIR=/build/engines"

This should utilize `NIX_BUILD_TOP` instead of `/build` or we risk writing to the fs lacking the sandbox.
