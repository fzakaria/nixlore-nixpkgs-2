From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Thu, 07 Apr 2022 17:36:08 +0000
Message-ID: <167016.rc845405010@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r845405010
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix b/pkgs/development/compilers/cudatoolkit/redist/build-cuda-redist-package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out
> +    mv * $out
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = attrs.name;
> +    license = lib.licenses.unfree;

Oh, by the way, we need `licenses.unfreeRedistributable`! I don't remember if I have filters for `meta.license.redistributable`, but numtide/nixpkgs-unfree iirc does
