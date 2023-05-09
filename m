From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix inputDerivation with passAsFile
Date: Tue, 09 May 2023 10:43:02 +0000
Message-ID: <230666.rc1188470976@nixpkgs.nixlore.dev>
In-Reply-To: <230666.rc1187616670@nixpkgs.nixlore.dev>
References: <230666@nixpkgs.nixlore.dev> <230666.rc1187616670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230666#discussion_r1188470976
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

Maybe put a newline in front so files can start with `-` without triggering echo flag handling?
```suggestion
         newline='
         '
         for var in $passAsFile; do
             pathVar="${var}Path"
             echo "${newline}$(<"${!pathVar}")" >> $out
```
