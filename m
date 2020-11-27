From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: gatt: new package
Date: Fri, 27 Nov 2020 17:59:14 +0000
Message-ID: <99669.rc531718881@nixpkgs.nixlore.dev>
In-Reply-To: <99669.patch.40f71959a9fe@nixpkgs.nixlore.dev>
References: <99669@nixpkgs.nixlore.dev> <99669.patch.40f71959a9fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99669#discussion_r531718881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gatt-python/default.nix b/pkgs/development/python-modules/gatt-python/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "gatt-python";
> +  version = "0.2.7";
> +  disabled = pythonOlder "3.4";
> +
> +  # there's no 0.2.7 tag on GitHub, which is what fetchPypi would do, so fetch manually
> +  src = fetchTarball {

Please use fetchPypi and do not hardcode the version number.
