From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Fri, 08 Apr 2022 11:36:46 +0000
Message-ID: <167016.rc846022559@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc845405010@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc845405010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r846022559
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

But! I thought I pointed at one of the expressions that were new. The `cudatoolkit` has had `unfree` license in previous revisions, so let's have that discussion in a separate PR
