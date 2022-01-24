From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Mon, 24 Jan 2022 18:20:00 +0000
Message-ID: <156510.rc791032519@nixpkgs.nixlore.dev>
In-Reply-To: <156510.rc790786553@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev> <156510.rc790786553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#discussion_r791032519
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -122,6 +123,19 @@ let
> [...]
> +    buildFlags = lib.optionals static [
> +      # Even though engines are disabled in static builds, we have to
> +      # override ENGINESDIR so the bin output doesn't end up with an
> +      # reference to the lib output.
> +      "ENGINESDIR=/"
> +    ];
> +
> +    installFlags = lib.optionals static [

I'm more comfortable with this, because it's limited in scope.  remove-references is a big hammer, and it would be very difficult to accidentally affect things I hadn't accounted for with it.
