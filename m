From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch: remove oneDNN dependency
Date: Sat, 29 Aug 2020 15:38:29 +0000
Message-ID: <96350.rc479661207@nixpkgs.nixlore.dev>
In-Reply-To: <96350.rc479658428@nixpkgs.nixlore.dev>
References: <96350@nixpkgs.nixlore.dev> <96350.rc479658428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96350#discussion_r479661207
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -159,9 +159,9 @@ in buildPythonPackage rec {
> [...]
>    USE_MKL = blas.implementation == "mkl";
>  
> -  # Unlike MKL, MKLDNN is FOSS, so we enable support for it by default. Note
> -  # that this was renamed to dnnl and then renamed again to oneDNN upstream, but
> -  # pytorch still calls it by the old name mkldnn.
> +  # Unlike MKL, oneDNN (née MKLDNN) is FOSS, so we enable support for
> +  # it by default. PyTorch currently uses its own vendored version
> +  # of oneDNN through Intel iDeep.

It would be really nice if you could contribute a patch upstream to support non-vendored distribution deps, but in the meantime this PR seems OK as it at least faithfully represents the status quo.
