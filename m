From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Fix some more issues on staging-next related to Python bootstrap changes
Date: Fri, 25 Aug 2023 00:18:00 +0000
Message-ID: <251240.rc1304990809@nixpkgs.nixlore.dev>
In-Reply-To: <251240.rc1304955761@nixpkgs.nixlore.dev>
References: <251240@nixpkgs.nixlore.dev> <251240.rc1304955761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251240#discussion_r1304990809
X-GitHub-Login: tjni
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

I added a comment to the first patch explaining it is there so that the second one applies cleanly. Thank you for checking and pointing it out.
