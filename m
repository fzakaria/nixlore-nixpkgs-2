From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnadd: init at 1.0.0
Date: Mon, 05 Oct 2020 15:47:21 +0000
Message-ID: <99248.rc499698224@nixpkgs.nixlore.dev>
In-Reply-To: <99248.patch.3a5b3ef85e8e@nixpkgs.nixlore.dev>
References: <99248@nixpkgs.nixlore.dev> <99248.patch.3a5b3ef85e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99248#discussion_r499698224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/dnadd/default.nix b/pkgs/tools/nix/dnadd/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = ownerj;
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1ljskfhvc68rw4w5vwknrddknh1xk3iw1z635am7si3x0k9m4ngr";
> +  };
> +  installPhase = ''
> +                 mkdir -p $out
> +                 make DESTDIR=$out install

Also, you can create the directory in `preInstall` and just use the default `installPhase`, passing the flags using `makeFlags` or `installFlags`.

Or better yet, use `install -D` in the `Makefile` so the `preInstall` is not even necessary.
