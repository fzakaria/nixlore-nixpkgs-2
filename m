From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rastertosag-gdi (cups driver): init at 0.1
Date: Thu, 01 Apr 2021 17:44:04 +0000
Message-ID: <118267.rc605836790@nixpkgs.nixlore.dev>
In-Reply-To: <118267.rc605824679@nixpkgs.nixlore.dev>
References: <118267@nixpkgs.nixlore.dev> <118267.rc605824679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118267#discussion_r605836790
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/cups-drv-rastertosag-gdi/default.nix b/pkgs/misc/cups/drivers/cups-drv-rastertosag-gdi/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    # port to python 3
> +    ( fetchpatch {
> +      url = "https://sources.debian.org/data/main/r/${pname}/0.1-7/debian/patches/0001-${pname}-python3.patch";
> +      sha256 = "1l3xbrs67025595k9ba5794q3s74anizpbxwsshcfhmbrzd9h8hg";
> +    })
> +  ];
> +  format = "other";
> +  nativeBuildInputs = [ (lib.attrsets.getBin cups) ];

Thanks for the hint and commit.  That's fine with me.  I usually use subsets of `lib` as I feel these are more readable and more self-documenting.  But it doesn't really make a difference here.
