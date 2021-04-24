From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.regex: 2020.11.13 -> 2021.4.4
Date: Sat, 24 Apr 2021 00:31:40 +0000
Message-ID: <118522.rc619553127@nixpkgs.nixlore.dev>
In-Reply-To: <118522.patch.1d54442bc3ff@nixpkgs.nixlore.dev>
References: <118522@nixpkgs.nixlore.dev> <118522.patch.1d54442bc3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118522#discussion_r619553127
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
> @@ -2,30 +2,30 @@
> [...]
> -  postCheck = ''
> -    echo "We now run tests ourselves, since the setuptools installer doesn't."
> -    ${python.interpreter} -c 'import test_regex; test_regex.test_main();'
> +  # Sources for different Python releases are located in same folder
> +  checkPhase = ''
> +    rm -r ${if !isPy27 then "regex_2" else "regex_3"}
> +    ${python.interpreter} -m unittest
>    '';

```
running install tests

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
```

For `python2Packages.regex` it doesn't seem to pick up the tests.
