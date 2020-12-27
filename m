From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.demjson: fix tests, enable on Python 3.x
Date: Sun, 27 Dec 2020 14:33:03 +0000
Message-ID: <107718.rc549120243@nixpkgs.nixlore.dev>
In-Reply-To: <107718.rc549118740@nixpkgs.nixlore.dev>
References: <107718@nixpkgs.nixlore.dev> <107718.rc549118740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107718#discussion_r549120243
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

Thanks for pointing that out. I looked through the nixpkgs documentation and also looked at the environment variables visible from inside `nix-shell -A pypy3Packages.demjson`, and didn't find any way to get the path to the interpreter. It seems to have already been substituted in place in the various bash functions visible in the bash shell.
