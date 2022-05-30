From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geomyidae: init at 0.50.1
Date: Mon, 30 May 2022 07:37:40 +0000
Message-ID: <175163.rc884511919@nixpkgs.nixlore.dev>
In-Reply-To: <175163.patch.90a741547ea7@nixpkgs.nixlore.dev>
References: <175163@nixpkgs.nixlore.dev> <175163.patch.90a741547ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175163#discussion_r884511919
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gopher/geomyidae/default.nix b/pkgs/applications/networking/gopher/geomyidae/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  buildInputs = [ libressl ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace /usr/local $out
> +    '';

Another option to avoid patching would be to override `PREFIX = /usr/local` using `make` arguments interface (untested): 

```suggestion
  makeFlags = [ "PREFIX=${placeholder "out"}" ];
```
