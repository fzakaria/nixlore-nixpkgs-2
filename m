From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fortran-fpm: init at 0.9.0
Date: Fri, 23 Jun 2023 17:34:50 +0000
Message-ID: <239035.rc1240097197@nixpkgs.nixlore.dev>
In-Reply-To: <239035.patch.b6e385c911c6@nixpkgs.nixlore.dev>
References: <239035@nixpkgs.nixlore.dev> <239035.patch.b6e385c911c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239035#discussion_r1240097197
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/fortran-fpm/default.nix b/pkgs/tools/package-management/fortran-fpm/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ pkgs.gfortran ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    mkdir -p ${buildPath}
> +    gfortran -J ${buildPath} -o ${buildPath}/${pname} $src
> +    runHook postBuild
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    
    mkdir -p ${buildPath}
    gfortran -J ${buildPath} -o ${buildPath}/${pname} $src
    
    runHook postBuild
  '';
```
formatting nitpick
