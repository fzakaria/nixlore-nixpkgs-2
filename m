From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devour: init at 12
Date: Tue, 10 Nov 2020 01:02:51 +0000
Message-ID: <103227.rc520219063@nixpkgs.nixlore.dev>
In-Reply-To: <103227.rc520114206@nixpkgs.nixlore.dev>
References: <103227@nixpkgs.nixlore.dev> <103227.rc520114206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103227#discussion_r520219063
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/devour/default.nix b/pkgs/tools/X11/devour/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "devour";
> +    rev = version;
> +    sha256 = "1qq5l6d0fn8azg7sj7a4m2jsmhlpswl5793clcxs1p34vy4wb2lp";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/local/usr/bin
> +    mv devour $out/local/usr/bin

That will give give you a devour executable named "bin" and we don't stick stuff in `usr`:

This is the right way:
`install -Dm555 -t $out/bin devour`
