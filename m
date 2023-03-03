From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Fri, 03 Mar 2023 02:57:44 +0000
Message-ID: <218265.rc1123979382@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.0c25f5aa7ffb@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.0c25f5aa7ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123979382
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/extension.nix b/pkgs/development/compilers/cudatoolkit/extension.nix
> @@ -7,11 +7,28 @@ final: prev: let
> [...]
>    cudatoolkitVersions = final.lib.importTOML ./versions.toml;
>  
> +  finalVersion = cudatoolkitVersions.${final.cudaVersion};
> +
> +  # Exposed as cudaPackages.backendStdenv.
> +  # We don't call it just "stdenv" to avoid confusion: e.g. this toolchain doesn't contain nvcc.
> +  # Instead, it's the back-end toolchain for nvcc to use.
> +  # We also use this to link a compatible libstdc++ (backendStdenv.cc.cc.lib)

might be good to link with the issue/logs showing what goes wrong without this
