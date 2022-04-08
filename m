From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Fri, 08 Apr 2022 20:28:53 +0000
Message-ID: <167016.rc846456892@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc845405010@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc845405010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r846456892
X-GitHub-Login: samuela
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

I think the question is whether or not patchelf constitutes modification or not... but IANAL. We can always change the licenses in the future as necessary. I'm not sure how to get a definitive answer on these kinds of things.
