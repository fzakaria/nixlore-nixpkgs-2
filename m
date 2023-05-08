From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix inputDerivation with passAsFile
Date: Mon, 08 May 2023 16:00:46 +0000
Message-ID: <230666.rc1187616670@nixpkgs.nixlore.dev>
In-Reply-To: <230666.patch.a295c4566e43@nixpkgs.nixlore.dev>
References: <230666@nixpkgs.nixlore.dev> <230666.patch.a295c4566e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230666#discussion_r1187616670
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -545,7 +545,12 @@ lib.extendDerivation
>         # binaries). By writing this to $out, Nix can find and register
>         # them as runtime dependencies (since Nix greps for store paths
>         # through $out to find them)
> -       args = [ "-c" "export > $out" ];
> +       args = [ "-c" ''
> +         export > $out
> +         for var in $passAsFile; do
> +             eval echo "\$(< \$${var}Path)" >> $out

Two suggestions basically,
 - `_` to avoid clobbering
 - `${!` as a better meta-variable name dereferencing syntax. (eval is evil)
```suggestion
         for _var in $passAsFile; do
             _fullVarName="${var}Path"
             echo "$(<"${!_fullVarName}")" >> $out
```
I hope I got it right.
We have some tests in `pkgs/test/stdenv/default.nix`. It'd be amazing if you could add one that checks that such a reference exists.
