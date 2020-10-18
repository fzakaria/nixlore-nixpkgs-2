From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] pythonPackages.pymc3: fix build, init pythonPackages.fastprogress at 1.0.0
Date: Sun, 18 Oct 2020 17:46:14 +0000
Message-ID: <100955.rc507191780@nixpkgs.nixlore.dev>
In-Reply-To: <100955.patch.f447235c9718@nixpkgs.nixlore.dev>
References: <100955@nixpkgs.nixlore.dev> <100955.patch.f447235c9718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100955#discussion_r507191780
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
> @@ -52,11 +57,24 @@ buildPythonPackage rec {
> [...]
>    # For some reason tests are run as a part of the *install* phase if enabled.
>    # Theano writes compiled code to ~/.theano hence we set $HOME.
> -  preInstall = "export HOME=$(mktemp -d)";
> -  postInstall = "rm -rf $HOME";
> +  # This branch is missing #97597 (and its predecessor #93560) meaning only
> +  # "/tmp" is exempt from NIX_ENFORCE_PURITY's objections when theano is
> +  # imported from within a nix build environment. therefore use libredirect
> +  # to convince the wrapper we are actually accessing "/tmp"

Same here:
```suggestion
  # This branch is missing #97597 (and its predecessor #93560), meaning only
  # "/tmp" is exempt from NIX_ENFORCE_PURITY's objections when theano is
  # imported from within a nix build environment. Therefore use libredirect
  # to convince the wrapper we are actually accessing "/tmp".
```
