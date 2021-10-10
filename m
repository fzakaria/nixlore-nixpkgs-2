From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dejagnu: 1.6.2 -> 1.6.3
Date: Sun, 10 Oct 2021 20:53:37 +0000
Message-ID: <141206.rc725696812@nixpkgs.nixlore.dev>
In-Reply-To: <141206.patch.fbb97444c3ab@nixpkgs.nixlore.dev>
References: <141206@nixpkgs.nixlore.dev> <141206.patch.fbb97444c3ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141206#discussion_r725696812
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dejagnu/default.nix b/pkgs/development/tools/misc/dejagnu/default.nix
> @@ -2,16 +2,24 @@
> [...]
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ expect ];
>  
> +  # dejagnu-1.6.3 can't successfully run tests in source tree:
> +  #   https://wiki.linuxfromscratch.org/lfs/ticket/4871
> +  preConfigure = ''
> +    mkdir BuildDir
> +    cd BuildDir

```suggestion
    mkdir build
    cd build
```
kind of a nit, but this is the build dir we use for out-of-tree builds with cmake
