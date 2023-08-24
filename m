From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Thu, 24 Aug 2023 14:02:53 +0000
Message-ID: <240498.rc1304387394@nixpkgs.nixlore.dev>
In-Reply-To: <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.patch.d5e5246e76a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1304387394
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -74,27 +72,49 @@ in
> [...]
> -        rm -f $out/lib64/*.a
> -      ''
> -      + ''
> +        mkdir -p "$out"
> +        mv * "$out"
> +        moveToOutput "lib64" "$lib"
> +        moveToOutput "lib" "$lib"
> +        moveToOutput "**/*.a" "$static"

Sanity check: are there no `*.a` archives in `lib` and `lib64`?
