From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Mon, 15 Nov 2021 12:29:09 +0000
Message-ID: <146058.rc749283165@nixpkgs.nixlore.dev>
In-Reply-To: <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r749283165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -84,75 +80,189 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  dontFixup = true;
> +
> +  preFixup = ''
> +    header "Strip sgxsdk prefix"
> +    for path in "$out/share/bin/environment" "$out/bin/sgx-gdb"
> +    do

```suggestion
    for path in "$out/share/bin/environment" "$out/bin/sgx-gdb"; do
```
