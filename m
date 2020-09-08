From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrbk: Fix shebangs
Date: Tue, 08 Sep 2020 21:38:38 +0000
Message-ID: <97465.rc485210602@nixpkgs.nixlore.dev>
In-Reply-To: <97465.patch.547b38233643@nixpkgs.nixlore.dev>
References: <97465@nixpkgs.nixlore.dev> <97465.patch.547b38233643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97465#discussion_r485210602
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ asciidoc asciidoctor makeWrapper ];
>  
> -  buildInputs = with perlPackages; [ perl DateCalc ];
> +  buildInputs = with perlPackages; [ perl DateCalc bash ];

```suggestion
  buildInputs = [ perlPackages.perl perlPackages.DateCalc bash ];
```
