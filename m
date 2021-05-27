From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Thu, 27 May 2021 15:22:32 +0000
Message-ID: <123535.rc640729731@nixpkgs.nixlore.dev>
In-Reply-To: <123535.patch.72b4e7fceab0@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev> <123535.patch.72b4e7fceab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#discussion_r640729731
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -212,12 +215,25 @@ lib.makeScope pkgs.newScope (self: with self; {
>        sourceRoot = "php-${php.version}/ext/${name}";
>  
>        enableParallelBuilding = true;
> -      nativeBuildInputs = [ php.unwrapped autoconf pkg-config re2c ];
> +      nativeBuildInputs = [

This change would be useful in `build-pecl.nix` for me as well! Not sure if it would apply generally to all `buildPecl` built packages, but right now I have to specify: 
```
nativeBuildInputs = [ pkg-config libgit2 (php.withExtensions ({all, ...}: with all; [tokenizer])) ];
```

for my own package.

Setting `internalDeps` doesn't seem to do anything with `buildPecl`. How am I supposed to use the `ext` directory?
