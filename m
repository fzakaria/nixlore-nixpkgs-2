From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catgirl: init at 1.6
Date: Tue, 16 Mar 2021 15:57:24 +0000
Message-ID: <115159.rc595308775@nixpkgs.nixlore.dev>
In-Reply-To: <115159.patch.96b9e5353e6f@nixpkgs.nixlore.dev>
References: <115159@nixpkgs.nixlore.dev> <115159.patch.96b9e5353e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115159#discussion_r595308775
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/catgirl/default.nix b/pkgs/applications/networking/irc/catgirl/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://git.causal.agency/catgirl/snapshot/${pname}-${version}.tar.gz";
> +    sha256 = "0shg02zidqqmvywqqsaazlgg9rd5lhhrvjx6n0lzmdfaawxywciv";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ctags ];
> +  buildInputs = [ ncurses libressl man ];

```suggestion
  nativeBuildInputs = [ ctags pkg-config ];
  buildInputs = [ libressl man ncurses ];
```
