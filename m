From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ocaml packages/hacl star
Date: Mon, 19 Jul 2021 07:39:39 +0000
Message-ID: <130277.rc672057512@nixpkgs.nixlore.dev>
In-Reply-To: <130277.patch.4efb520719ea@nixpkgs.nixlore.dev>
References: <130277@nixpkgs.nixlore.dev> <130277.patch.4efb520719ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130277#discussion_r672057512
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hacl-star/raw.nix b/pkgs/development/ocaml-modules/hacl-star/raw.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    make -C raw install-hacl-star-raw
> +  '';
> +
> +  createFindlibDestdir = true;

You can use the following instead:
~~~
preInstall = ''
  mkdir -p $OCAMLFIND_DESTDIR/stublibs
'';
~~~
