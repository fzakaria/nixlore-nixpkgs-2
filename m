From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_2-dev: init at dev.go2go branch
Date: Thu, 24 Dec 2020 21:59:49 +0000
Message-ID: <107538.rc548754330@nixpkgs.nixlore.dev>
In-Reply-To: <107538.patch.fd6f76bf9bb2@nixpkgs.nixlore.dev>
References: <107538@nixpkgs.nixlore.dev> <107538.patch.fd6f76bf9bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107538#discussion_r548754330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/2-dev.nix b/pkgs/development/compilers/go/2-dev.nix
> @@ -0,0 +1,262 @@
> [...]
> +    # We only set it when cross-compiling.
> +    export CC=${buildPackages.stdenv.cc}/bin/cc
> +    ''}
> +    ulimit -a
> +  '';
> +
> +  postBuild = ''
> +    (cd src && ./make.bash)

```suggestion
    pushd src
    ./make.bash
    popd
```
