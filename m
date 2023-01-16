From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 16 Jan 2023 02:27:29 +0000
Message-ID: <210685.rc1070763062@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1070255496@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1070255496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1070763062
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/build-julia-package.nix b/pkgs/development/compilers/julia/build-julia-package.nix
> @@ -0,0 +1,172 @@
> [...]
> +
> +    export JULIA_LOAD_PATH=$out/share/julia/packages:${juliaLoadPath}:$JULIA_LOAD_PATH
> +    export JULIA_DEPOT_PATH=$out/share/julia:${julia}/share/julia:${juliaDepotPath}
> +
> +    mkdir -p $out/share/julia/artifacts
> +    for path in ${lib.concatMapStringsSep " " (p: p + "/share/julia/artifacts/*") juliaArtifacts}; do
> +        ln -s $path $out/share/julia/artifacts/$(basename $path);
> +    done

The snippet bellow as julia's setupHook should do (unsure about the artifacts part, but it do allows julia to load other packages.) 
```bash
# julia perfers it's search paths to be with a trailing empty entry
# which denotes the default search path
addToJuliaSearchPath() {
    local varName="$1"
    local dir="$2"
    if [[ -d "$dir" && "${!varName:+:${!varName}:}" != *":${dir}:"* ]]; then
        export "${varName}=${dir}:${!varName:+${!varName}}"
    fi
}

addJuliaPath() {
    addToJuliaSearchPath JULIA_LOAD_PATH  $1/share/julia/packages
    addToJuliaSearchPath JULIA_DEPOT_PATH $1/share/julia
}

if [ -z "${dontAddJuliaPath:-}" ]; then
    addEnvHooks "$hostOffset" addJuliaPath
fi
```
