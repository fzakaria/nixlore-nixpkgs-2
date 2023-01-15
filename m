From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sun, 15 Jan 2023 13:20:15 +0000
Message-ID: <210685.rc1070593054@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1070253625@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1070253625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1070593054
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-env.nix b/pkgs/development/compilers/julia/build-env.nix
> @@ -0,0 +1,22 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  pathsToLink = [ "/share/julia" ];
> +
> +  postBuild = ''
> +      makeWrapper ${julia}/bin/julia $out/bin/julia \
> +        --set JULIA_LOAD_PATH "$JULIA_LOAD_PATH:$out/share/julia/packages" \
> +        --set JULIA_DEPOT_PATH "$JULIA_DEPOT_PATH:$out/share/julia"

`--suffix` doesn't work because it doesn't prepend the writable default paths.
```julia
ERROR: IOError: mkdir("/nix/store/862s5nhiqmmdyif2f5yl1xlw4arsc79b-julia-env/share/julia/logs"; mode=0o777): read-only file system (EROFS)
...
```
