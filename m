From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmvg: unstable-2022-12-30 -> 2.1
Date: Wed, 20 Sep 2023 13:01:04 +0000
Message-ID: <256126.rc1331597177@nixpkgs.nixlore.dev>
In-Reply-To: <256126.patch.91414c639fe1@nixpkgs.nixlore.dev>
References: <256126@nixpkgs.nixlore.dev> <256126.patch.91414c639fe1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256126#discussion_r1331597177
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -1,34 +1,64 @@
> [...]
> +    sha256 = "sha256-rzxJW73Alr6wI6BnzdZunN1d1ZaedAcdipnZFhm4gpw=";
>    };
>  
> -  buildInputs = [ libjpeg zlib libpng eigen libtiff cereal openmp ceres-solver ];
> +  # Pretend we checked out the dependency submodules
> +  postUnpack = ''
> +    mkdir "$sourceRoot"/src/dependencies/cereal/include
> +  '';

```suggestion
  postPatch = ''
    mkdir src/dependencies/cereal/include
  '';
```

There is no need to reference sourceRoot explicitly.
