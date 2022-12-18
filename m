From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasmfmt: unstable-2021-04-24 -> unstable-2022-09-15
Date: Sun, 18 Dec 2022 01:55:00 +0000
Message-ID: <206414.rc1051510395@nixpkgs.nixlore.dev>
In-Reply-To: <206414.rc1051198543@nixpkgs.nixlore.dev>
References: <206414@nixpkgs.nixlore.dev> <206414.rc1051198543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206414#discussion_r1051510395
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nasmfmt/default.nix b/pkgs/development/tools/nasmfmt/default.nix
> @@ -1,22 +1,27 @@
> [...]
> +    rev = "127dbe8e72376c67d7dff89010ccfb49fc7b533e";
> +    hash = "sha256-1c7ZOdoM0/Us7cnTT3sds2P5pcCedrCfl0GqQBnf9Rk=";
>    };
>  
> -  goPackagePath = "github.com/yamnikov-oleg/nasmfmt";
> +  vendorHash = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +
> +  preBuild = ''

If you set vendorHash to empty, you will see:
```
go: go.mod file not found in current directory or any parent directory; see 'go help modules'
```
Per `buildGoModule`, `package` depends on `go-module`. So `go-module` goes first. But there is no `postPatch` hook in `go-module`. Consequently, there is no `go.mod` file when building `go-module`.
