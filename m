From: "gmemstr" <gmemstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: fix build and update to v2.0.2
Date: Tue, 03 Oct 2023 16:24:30 +0000
Message-ID: <253235.rc1344397277@nixpkgs.nixlore.dev>
In-Reply-To: <253235.patch.3184b552a72f@nixpkgs.nixlore.dev>
References: <253235@nixpkgs.nixlore.dev> <253235.patch.3184b552a72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253235#discussion_r1344397277
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
> @@ -42,29 +72,43 @@ buildGoModule rec {
>    subPackages = [ "cmd/..." ];
>  
>    preBuild = ''
> -    export HOME=$TEMPDIR
> +    export HOME=$(mktemp -d)
> +

From testing locally, this allows us to pick up the ESBuild binary

```suggestion
    export HOME=$(mktemp -d)
    export ESBUILD_BINARY_PATH=${ESBUILD_BINARY_PATH}
```
