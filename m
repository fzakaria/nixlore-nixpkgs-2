From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikitimage: 0.18.1 -> 0.18.3
Date: Sun, 12 Sep 2021 02:08:19 +0000
Message-ID: <137038.rc706729265@nixpkgs.nixlore.dev>
In-Reply-To: <137038.patch.7f7525794ae9@nixpkgs.nixlore.dev>
References: <137038@nixpkgs.nixlore.dev> <137038.patch.7f7525794ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137038#discussion_r706729265
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -41,14 +48,51 @@ buildPythonPackage rec {
> [...]
> +  # (3) Therefore, tests should be run on the installed package in nix store.
>  
> -  # No tests in archive
> -  doCheck = false;
> +  # See e.g. https://discourse.nixos.org/t/cant-import-cythonized-modules-at-checkphase/14207 on why the following is needed.
> +  preCheck = ''
> +    rm -r skimage
> +  '';

I just packaged another cython package, and didn't need this in the end. [Commit here](https://github.com/samuela/nixpkgs/commit/8fda9a49a7b0bf6159d2bb46c64022cffe59dce0). Have you tried removing this now that pytest is being pointed towards `installedPackageRoot`?
