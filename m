From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.demjson: fix tests, enable on Python 3.x
Date: Sun, 27 Dec 2020 14:18:20 +0000
Message-ID: <107718.rc549118740@nixpkgs.nixlore.dev>
In-Reply-To: <107718.patch.2b51f96c073f@nixpkgs.nixlore.dev>
References: <107718@nixpkgs.nixlore.dev> <107718.patch.2b51f96c073f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107718#discussion_r549118740
X-GitHub-Login: SuperSandro2000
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

```suggestion
    PYTHONPATH=build/lib ${python.interpreter} test/test_demjson.py
```

I am not sure how to get the interpreter from buildPythonPackage but we can't use python here or it breaks on pypy.
