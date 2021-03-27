From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Sat, 27 Mar 2021 18:15:51 +0000
Message-ID: <116826.rc602775379@nixpkgs.nixlore.dev>
In-Reply-To: <116826.patch.2cedaac1cb9f@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.patch.2cedaac1cb9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r602775379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/xa/xa.nix b/pkgs/development/compilers/xa/xa.nix
> @@ -8,22 +8,26 @@ stdenv.mkDerivation rec {
> [...]
> +      --replace "LDFLAGS =" "LDFLAGS ?="
>    '';
>  
> -  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +  makeFlags = [
> +    "DESTDIR:=$(out)"
> +    "CC:=$(CC)"
> +    "LD:=$(CC)"

```suggestion
    "CC:=${stdenv.cc.targetPrefix}cc"
    "LD:=${stdenv.cc.targetPrefix}cc"
```
