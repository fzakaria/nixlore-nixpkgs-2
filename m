From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.demjson: fix tests, enable on Python 3.x
Date: Mon, 28 Dec 2020 05:02:24 +0000
Message-ID: <107718.rc549214701@nixpkgs.nixlore.dev>
In-Reply-To: <107718.rc549118740@nixpkgs.nixlore.dev>
References: <107718@nixpkgs.nixlore.dev> <107718.rc549118740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107718#discussion_r549214701
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/demjson/default.nix b/pkgs/development/python-modules/demjson/default.nix
> @@ -3,13 +3,18 @@
> [...]
>      inherit pname version;
>      sha256 = "0ygbddpnvp5lby6mr5kz60la3hkvwwzv3wwb3z0w9ngxl0w21pii";
>    };
>  
> +  checkPhase = stdenv.lib.optionalString isPy3k ''
> +    2to3 -w test/test_demjson.py
> +  '' + ''
> +    PYTHONPATH=build/lib python test/test_demjson.py

I found that several other expressions under `pkgs/development/python-modules` seem to take `python` as an argument alongside `buildPythonPackage`. I don't know that anything guarantees that they will be called with compatible values for their `python` and `buildPythonPackage` arguments (specifically that the supplied `buildPythonPackage` will use the same Python as what's passed in via the `python` argument), but that seems to be how things are currently done.

I adopted that pattern and tested that this builds on all pypy versions as well.
