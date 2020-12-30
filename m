From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.mirage: fix build by adding missing deps
Date: Wed, 30 Dec 2020 14:55:41 +0000
Message-ID: <107914.rc550222019@nixpkgs.nixlore.dev>
In-Reply-To: <107914.patch.bca81534f054@nixpkgs.nixlore.dev>
References: <107914@nixpkgs.nixlore.dev> <107914.patch.bca81534f054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107914#discussion_r550222019
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage/default.nix b/pkgs/development/ocaml-modules/mirage/default.nix
> @@ -1,25 +1,34 @@
> [...]
> +    stdlib-shims
> +  ];
>  
> -  installPhase = ''
> -    runHook preInstall
> -    dune install --prefix=$out --libdir=$dev/lib/ocaml/${ocaml.version}/site-lib/ ${pname}
> -    runHook postInstall
> -  '';

Why has this been removed? IMHO, it should be restored.
