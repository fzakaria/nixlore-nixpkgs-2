From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Mon, 22 Nov 2021 12:30:05 +0000
Message-ID: <141212.rc754227119@nixpkgs.nixlore.dev>
In-Reply-To: <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev> <141212.patch.4bc8cbaf4a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#discussion_r754227119
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -1,64 +1,74 @@
> [...]
> +  postBuild = ''
> +    make gen-device
> +  '';
>  
>    postInstall = ''
> -    mkdir -p $out/share/tinygo
> +    mkdir -p $out/share/tinygo $out/libexec/tinygo
>      cp -a lib src targets $out/share/tinygo

You don't need to copy that much! Most of the files in lib are not necessary. You can check the `build/releases` target in the Makefile to see which files are. In fact, you could perhaps run `make build/release` to copy exactly these files to build/release and then copy lib out of it: this list of files tends to change over time.

```suggestion
    make build/release
    cp -a build/release/tinygo/lib src targets $out/share/tinygo
```
