From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysideShiboken: fix build with python 3.9
Date: Thu, 20 May 2021 22:44:31 +0000
Message-ID: <123778.rc636523289@nixpkgs.nixlore.dev>
In-Reply-To: <123778.rc636381826@nixpkgs.nixlore.dev>
References: <123778@nixpkgs.nixlore.dev> <123778.rc636381826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123778#discussion_r636523289
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/shiboken.nix b/pkgs/development/python-modules/pyside/shiboken.nix
> @@ -39,8 +42,17 @@ buildPythonPackage rec {
> [...]
> -  # gcc6 patch was also sent upstream: https://github.com/pyside/Shiboken/pull/86
> -  patches = [ ./gcc6.patch ] ++ (lib.optional (isPy35 || isPy36 || isPy37) ./shiboken_py35.patch);
> +  patches = [
> +    # gcc6 patch was also sent upstream: https://github.com/pyside/Shiboken/pull/86
> +    ./gcc6.patch
> +    (lib.optional (isPy35 || isPy36 || isPy37 || isPy38 || isPy39 ) ./shiboken_py35.patch)
> +    (fetchurl {
> +      # https://github.com/pyside/Shiboken/pull/90

`tp_print` was mostly used on python 2.x, unused on python 3.x and was [removed on python 3.9](https://docs.python.org/3/whatsnew/3.9.html#id3) - that's why pysideShiboken broke.

The patch just add a check to ignore `tp_print` on python 3.x.
