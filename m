From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Mon, 03 May 2021 21:44:36 +0000
Message-ID: <121546.rc625387429@nixpkgs.nixlore.dev>
In-Reply-To: <121546.rc625151810@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.rc625151810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r625387429
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,98 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://sourceforge/firebird/Firebird-${version}.tar.bz2";
> -    sha256 = "06hp6bq5irqvm3h03s79qjgcc3jsjpq150y9aq7anklx9v4nhfqa";
> -  };
> -
> +  configurePhase = ''
> +    ./autogen.sh $configureFlags --prefix=$out
> +  '';

What do you mean? Move "--prefix=$out" to configureFlags?
If that is what you meant. I have moved it then.
