From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add KLU support to sundials
Date: Sat, 08 Aug 2020 12:45:52 +0000
Message-ID: <94930.rc467461707@nixpkgs.nixlore.dev>
In-Reply-To: <94930.patch.ee6ff909a8e7@nixpkgs.nixlore.dev>
References: <94930@nixpkgs.nixlore.dev> <94930.patch.ee6ff909a8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94930#discussion_r467461707
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -5,7 +5,9 @@
>  , blas
>  , lapack
>  , gfortran
> -, lapackSupport ? true }:
> +, suitesparse
> +, lapackSupport ? true
> +, kluSupport ? true }:

Should we make the default false so as not to break other packages which might use this? For example, `scikits-odes` does not need `kluSupport`.
