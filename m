From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catgirl: init at 1.6
Date: Fri, 05 Mar 2021 15:51:44 +0000
Message-ID: <115159.rc588409565@nixpkgs.nixlore.dev>
In-Reply-To: <115159.patch.96b9e5353e6f@nixpkgs.nixlore.dev>
References: <115159@nixpkgs.nixlore.dev> <115159.patch.96b9e5353e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115159#discussion_r588409565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/catgirl/default.nix b/pkgs/applications/networking/irc/catgirl/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "1.6";
> +
> +  src = fetchurl {
> +    url = "https://git.causal.agency/catgirl/snapshot/${pname}-${version}.tar.gz";
> +    sha256 = "0shg02zidqqmvywqqsaazlgg9rd5lhhrvjx6n0lzmdfaawxywciv";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ncurses libressl man ctags ];

```suggestion
  nativeBuildInputs = [ pkg-config man ];
  
  buildInputs = [ ncurses libressl ctags ];
  
  strictDeps = true;
```

Most likely this is correct but I am not completely sure.
