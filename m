From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jax/jaxlib upgrade
Date: Wed, 14 Jun 2023 19:17:05 +0000
Message-ID: <237648.rc1230063540@nixpkgs.nixlore.dev>
In-Reply-To: <237648.rc1229537537@nixpkgs.nixlore.dev>
References: <237648@nixpkgs.nixlore.dev> <237648.rc1229537537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237648#discussion_r1230063540
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -206,7 +208,11 @@ let
>        build --action_env=PYENV_ROOT
>        build --python_path="${python}/bin/python"
>        build --distinct_host_configuration=false
> -      build --define PROTOBUF_INCLUDE_PATH="${protobuf}/include"
> +      build --define PROTOBUF_INCLUDE_PATH="${pkgs.protobuf}/include"
> +    '' + lib.optionalString (stdenv.targetPlatform.isx86_64 && stdenv.targetPlatform.isUnix) ''
> +      build --config=avx_posix

ah didn't know that existed! would that be 
```
    '' + lib.optionalString (stdenv.targetPlatform.avxSupport && stdenv.targetPlatform.isUnix) ''
```
then?
