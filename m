From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnadd: init at 1.0.0
Date: Mon, 05 Oct 2020 15:46:07 +0000
Message-ID: <99248.rc499697453@nixpkgs.nixlore.dev>
In-Reply-To: <99248.patch.3a5b3ef85e8e@nixpkgs.nixlore.dev>
References: <99248@nixpkgs.nixlore.dev> <99248.patch.3a5b3ef85e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99248#discussion_r499697453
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

I would suggest using `PREFIX` instead of `DESTDIR` to better match the [GNU standards](https://www.gnu.org/prep/standards/html_node/Directory-Variables.html#index-libexecdir). `DESTDIR` has a [different meaning](https://www.gnu.org/prep/standards/html_node/DESTDIR.html#DESTDIR) and should not be used in Nixpkgs (https://github.com/NixOS/nixpkgs/issues/65718).
