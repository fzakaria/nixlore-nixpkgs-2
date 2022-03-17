From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: cudatoolkit is necessary in propagatedBuildInputs when cudaSupport is enabled
Date: Thu, 17 Mar 2022 06:50:16 +0000
Message-ID: <164176.rc828801621@nixpkgs.nixlore.dev>
In-Reply-To: <164176.rc826477560@nixpkgs.nixlore.dev>
References: <164176@nixpkgs.nixlore.dev> <164176.rc826477560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164176#discussion_r828801621
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -268,6 +268,7 @@ buildPythonPackage {
>  
>    nativeBuildInputs = lib.optional cudaSupport addOpenGLRunpath;
>  
> +  # Note that cudatoolkit is necessary since jaxlib looks for "ptxas" in $PATH.

This will work in a) the building of dependents and b) when using `nix-shell -p pkgs-that-depends-on-jaxlib` however it will fail with c) `python3.withPackages`. It works in a) and b) because you have a build environment where `$PATH` is set up. It will fail with `python3.withPackages` because the constructed environment contains only Python packages, which `cudatoolkit` is not.

This is therefore not the right solution. Preferred solution is to patch in the references. If that is not possible, create a symlink in `$out` of `jaxlib` to the executable of interest.
