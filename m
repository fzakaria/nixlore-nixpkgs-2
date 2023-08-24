From: "ChrisPattison" <ChrisPattison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Fix some more issues on staging-next related to Python bootstrap changes
Date: Thu, 24 Aug 2023 23:10:15 +0000
Message-ID: <251240.rc1304955761@nixpkgs.nixlore.dev>
In-Reply-To: <251240.patch.b4c7f18e214d@nixpkgs.nixlore.dev>
References: <251240@nixpkgs.nixlore.dev> <251240.patch.b4c7f18e214d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251240#discussion_r1304955761
X-GitHub-Login: ChrisPattison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proxy-py/default.nix b/pkgs/development/python-modules/proxy-py/default.nix
> @@ -29,6 +31,21 @@ buildPythonPackage rec {
>      hash = "sha256-dA7a9RicBFCSf6IoGX/CdvI8x/xMOFfNtyuvFn9YmHI=";
>    };
>  
> +  patches = [
> +    # https://github.com/abhinavsingh/proxy.py/pull/1209
> +    (fetchpatch {
> +      name = "update-build-dependencies.patch";
> +      url = "https://github.com/abhinavsingh/proxy.py/commit/2e535360ce5ed9734f2c00dc6aefe5ebd281cea5.patch";

This patch looks a bit brittle. Can we confirm that a later released version of `setuptools-scm` won't break this?
