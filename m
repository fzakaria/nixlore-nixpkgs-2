From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cleanup2
Date: Wed, 10 Nov 2021 20:40:42 +0000
Message-ID: <145410.rc746969274@nixpkgs.nixlore.dev>
In-Reply-To: <145410.patch.dfcfa365155d@nixpkgs.nixlore.dev>
References: <145410@nixpkgs.nixlore.dev> <145410.patch.dfcfa365155d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145410#discussion_r746969274
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/easyrsa/2.x.nix b/pkgs/tools/networking/easyrsa/2.x.nix
> @@ -22,7 +32,7 @@ stdenv.mkDerivation {
>      for prog in $(find "$out/share/easy-rsa" -executable -type f); do
>        makeWrapper "$prog" "$out/bin/$(basename $prog)" \
>          --set EASY_RSA "$out/share/easy-rsa" \
> -        --set OPENSSL "${openssl.bin}/bin/openssl" \
> +        --set OPENSSL "${lib.getLib openssl}/bin/openssl" \

This seems wrong:

```
$ nix-repl
nix-repl> toString (lib.getLib pkgs.openssl)
"/nix/store/4frnjf7jr2cc5k5wfqjapvszanmc8nq9-openssl-1.1.1l"

nix-repl> toString openssl.bin
"/nix/store/10jzrky6qp59qm75zwxxjysyzphywznj-openssl-1.1.1l-bin"

$ ls -lah /nix/store/4frnjf7jr2cc5k5wfqjapvszanmc8nq9-openssl-1.1.1l
total 2.7M
dr-xr-xr-x    4 root root     28 dez 31  1969 .
drwxrwxr-t 5948 root nixbld 2.4M nov 10 17:18 ..
dr-xr-xr-x    3 root root     17 dez 31  1969 etc
dr-xr-xr-x    3 root root    107 dez 31  1969 lib
```
