From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysideShiboken: fix build with python 3.9
Date: Thu, 20 May 2021 18:49:59 +0000
Message-ID: <123778.rc636381826@nixpkgs.nixlore.dev>
In-Reply-To: <123778.patch.987fcf52cf2e@nixpkgs.nixlore.dev>
References: <123778@nixpkgs.nixlore.dev> <123778.patch.987fcf52cf2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123778#discussion_r636381826
X-GitHub-Login: jonringer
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

do you mind also commenting why this is relevant? easier when revisiting this
