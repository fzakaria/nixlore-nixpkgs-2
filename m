From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: Fix shebangs
Date: Tue, 29 Dec 2020 17:23:34 +0000
Message-ID: <97465.rc549785453@nixpkgs.nixlore.dev>
In-Reply-To: <97465.patch.547b38233643@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev> <97465.patch.547b38233643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465#discussion_r549785453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -10,9 +22,9 @@ stdenv.mkDerivation rec {
>      sha256 = "153inyvvnl17hq1w3nsa783havznaykdam2yrj775bmi2wg6fvwn";
>    };
>  
> -  nativeBuildInputs = [ asciidoc asciidoctor makeWrapper ];
> +  nativeBuildInputs = [ buildPackages.asciidoc buildPackages.asciidoctor makeWrapper ];
>  
> -  buildInputs = with perlPackages; [ perl DateCalc ];
> +  buildInputs = [ bash ] ++ (with perlPackages; [ perl DateCalc ]);

```suggestion
  buildInputs = (with perlPackages; [ perl DateCalc ]);
```

I don't think this is needed because we do not compile against it.
