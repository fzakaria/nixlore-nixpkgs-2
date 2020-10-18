From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] pythonPackages.pymc3: fix build, init pythonPackages.fastprogress at 1.0.0
Date: Sun, 18 Oct 2020 17:44:04 +0000
Message-ID: <100955.rc507191513@nixpkgs.nixlore.dev>
In-Reply-To: <100955.patch.f7b9e6a15f35@nixpkgs.nixlore.dev>
References: <100955@nixpkgs.nixlore.dev> <100955.patch.f7b9e6a15f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100955#discussion_r507191513
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
> @@ -68,9 +69,22 @@ in buildPythonPackage rec {
> [...]
>  
> -  preCheck = ''
> +  # needs to be postFixup so it runs before pythonImportsCheck even when
> +  # doCheck = false (meaning preCheck would be disabled).
> +  # this branch is missing #97597 (and its predecessor #93560) meaning only
> +  # "/tmp" is exempt from NIX_ENFORCE_PURITY's objections when theano is
> +  # imported from within a nix build environment. therefore use libredirect
> +  # to convince the wrapper we are actually accessing "/tmp"

Begin sentences in comments with a capital letter. Also I think a comma more is needed:
```suggestion
  # Needs to be postFixup so it runs before pythonImportsCheck even when
  # doCheck = false (meaning preCheck would be disabled).
  # This branch is missing #97597 (and its predecessor #93560), meaning only
  # "/tmp" is exempt from NIX_ENFORCE_PURITY's objections when theano is
  # imported from within a nix build environment. Therefore use libredirect
  # to convince the wrapper we are actually accessing "/tmp".
```
