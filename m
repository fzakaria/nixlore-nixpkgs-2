From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2021-1 -> 2022
Date: Sun, 30 Oct 2022 21:30:54 +0000
Message-ID: <191966.rc1008929428@nixpkgs.nixlore.dev>
In-Reply-To: <191966.patch.f6b110fb50d8@nixpkgs.nixlore.dev>
References: <191966@nixpkgs.nixlore.dev> <191966.patch.f6b110fb50d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191966#discussion_r1008929428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -39,26 +58,27 @@ in stdenv.mkDerivation rec {
> [...]
> -  '' else null;
> +  postUnpack = lib.optionalString stdenv.isDarwin ''
> +    mv $sourceRoot.app $sourceRoot
> +  '';
>  
>    postPatch = ''
> -    patchShebangs .
> +    patchShebangs lib/Tools/* bin/*

```suggestion
    patchShebangs lib/Tools/ bin/
```
