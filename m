From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Wed, 23 Mar 2022 01:20:22 +0000
Message-ID: <164879.rc832756358@nixpkgs.nixlore.dev>
In-Reply-To: <164879.patch.0cf88814bdcd@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev> <164879.patch.0cf88814bdcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#discussion_r832756358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -36,6 +36,21 @@ stdenv.mkDerivation rec {
> [...]
> +    # fix rpath for tests, needed since PROJ 9.0
> +    for file in ./bin/*
> +      do
> +  '' + lib.optionalString stdenv.isDarwin ''
> +      if ! [[ "$file" = ./bin/invgeod ]] &&
> +         ! [[ "$file" = ./bin/proj ]]
> +        then
> +          install_name_tool -add_rpath $(pwd)/lib $file

```suggestion
      if [[ "$file" != ./bin/invgeod && "$file" != ./bin/proj ]]; then
        install_name_tool -add_rpath $(pwd)/lib $file
```
