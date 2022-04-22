From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 22 Apr 2022 01:52:00 +0000
Message-ID: <168745.rc855708297@nixpkgs.nixlore.dev>
In-Reply-To: <168745.rc855698743@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.rc855698743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r855708297
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -30,23 +30,58 @@
> [...]
> -assert !cudaSupport || (let majorIs = lib.versions.major cudatoolkit.version;
> +assert cudaSupport -> (let majorIs = cudaPackages.cudaMajorVersion;
>                          in majorIs == "9" || majorIs == "10" || majorIs == "11");
>  
>  # confirm that cudatoolkits are sync'd across dependencies
> -assert !(MPISupport && cudaSupport) || mpi.cudatoolkit == cudatoolkit;
> -assert !cudaSupport || magma.cudatoolkit == cudatoolkit;
> +# TODO: verify it's OK to equality-compare cudaPackages (which are attrsets, scopes, or whatever)

With help from [#nix-lang:nixos.org](https://matrix.to/#/#nix-lang:nixos.org):

- `==` evaluates terms into values
- ...and proceeds with [eqValues](https://github.com/NixOS/nix/blob/c9a29d0d92529338026190374d0e7e886f486e47/src/libexpr/eval.cc#L1602-L1607)

The latter:

- will probably immediately return `true` in absence of overrides, because of `&v1 == &v2` special case
- otherwise recurse intro the attrset
  - for attributes-derivations this would cause evaluation of their `outPath`s
  - for functions (`overrideScope'`?) it would immediately return `false`

TLDR: I think it means that we'll essentially require pointer-equality with potentially slow negative branch. I can be wrong
