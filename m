From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0ad A24b building now
Date: Thu, 25 Feb 2021 18:52:13 +0000
Message-ID: <114386.rc583083668@nixpkgs.nixlore.dev>
In-Reply-To: <114386.patch.d1dad9125341@nixpkgs.nixlore.dev>
References: <114386@nixpkgs.nixlore.dev> <114386.patch.d1dad9125341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114386#discussion_r583083668
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -1,30 +1,115 @@
> [...]
> -    sha256 = "0draa53xg69i5qhqym85658m45xhwkbiimaldj4sr3703rjgggq1";
> +   url = "http://releases.wildfiregames.com/0ad-${version}-alpha-unix-build.tar.xz";
> +   sha256 = "1a1py45hkh2cswi09vbf9chikgxdv9xplsmg6sv6xhdznv4j6p1j";
>    };
>  
> -  nativeBuildInputs = [ python2 perl pkg-config ];
> +  #this is required so SpiderMonkey builds with (cargo-link is searching impure paths)
> +  NIX_ENFORCE_PURITY=0;

Please add spaces around the `=`.
