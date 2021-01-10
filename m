From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enigma: init at 1.21
Date: Sun, 10 Jan 2021 02:35:59 +0000
Message-ID: <108902.rc554500101@nixpkgs.nixlore.dev>
In-Reply-To: <108902.rc554494114@nixpkgs.nixlore.dev>
References: <108902@nixpkgs.nixlore.dev> <108902.rc554494114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108902#discussion_r554500101
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/enigma/default.nix b/pkgs/games/enigma/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/enigma-game/enigma-${version}.tar.gz";
> +    sha256 = "d872cf067d8eb560d3bb1cb17245814bc56ac3953ae1f12e2229c8eb6f82ce01";
> +  };
> +
> +  # patches lifted from Arch
> +  patches = [ ./src_client.cc.patch ./src_lev_Proxy.cc.patch ./src_Value.cc.patch ];

We could, but it wouldn't be fun, because the patches require different `-p0`/`-p1` settings...
