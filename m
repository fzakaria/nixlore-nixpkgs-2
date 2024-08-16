From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Fri, 16 Aug 2024 14:56:05 +0000
Message-ID: <222407.rc1719961433@nixpkgs.nixlore.dev>
In-Reply-To: <222407.patch.ff178bb18f21@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev> <222407.patch.ff178bb18f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#discussion_r1719961433
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -113,10 +125,14 @@ stdenv.mkDerivation ({
>    enableParallelBuilding = parallelBuild;
>  
>    postPatch = ''
> -    patchShebangs make
> +    substituteInPlace lib/wx/c_src/wxe_impl.cpp \
> +      --replace 'temp > NULL' 'temp != NULL'

```suggestion
      --replace 'temp > NULL' 'temp != NULL'
```
Please use `" "` instead of `' '`.
