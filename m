From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.doit: 0.35.0 -> 0.36.0
Date: Sat, 13 Aug 2022 17:01:39 +0000
Message-ID: <183087.rc945169222@nixpkgs.nixlore.dev>
In-Reply-To: <183087.patch.12570906b2a3@nixpkgs.nixlore.dev>
References: <183087@nixpkgs.nixlore.dev> <183087.patch.12570906b2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183087#discussion_r945169222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doit/default.nix b/pkgs/development/python-modules/doit/default.nix
> @@ -30,15 +34,24 @@ buildPythonPackage rec {
> [...]
> -  # hangs on darwin
> -  doCheck = !stdenv.isDarwin;
> +  checkInputs = [
> +    configclass
> +    doit-py
> +    mergedict
> +    mock
> +    pyflakes

We do not want to run linters in checkPhase
