From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dune: let dune 1 install itself
Date: Tue, 12 Jan 2021 21:08:14 +0000
Message-ID: <109143.rc556095701@nixpkgs.nixlore.dev>
In-Reply-To: <109143.patch.d71174367a86@nixpkgs.nixlore.dev>
References: <109143@nixpkgs.nixlore.dev> <109143.patch.d71174367a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109143#discussion_r556095701
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/dune/default.nix b/pkgs/development/tools/ocaml/dune/default.nix
> @@ -15,20 +15,18 @@ stdenv.mkDerivation rec {
> [...]
> -
> -  meta = {
> +  meta = with lib; {
>      homepage = "https://dune.build/";
>      description = "A composable build system";
> -    maintainers = [ stdenv.lib.maintainers.vbgl stdenv.lib.maintainers.marsam ];
> -    license = stdenv.lib.licenses.mit;
> +    maintainers = [ maintainers.vbgl maintainers.marsam ];

You could do:
```
maintainers = with maintainers; [ vbgl marsam ];
```
