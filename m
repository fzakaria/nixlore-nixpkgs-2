From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Fri, 26 Nov 2021 06:56:44 +0000
Message-ID: <141883.rc757265953@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc756808405@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc756808405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r757265953
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix b/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # fix tests
> +    export HOME=/tmp
> +  '';
> +
> +  # use original name as alias
> +  postInstall = ''
> +    rm $out/bin/pro2cmake.py
> +    ln -s ${pname} $out/bin/pro2cmake.py

> so that the final system has no reference to the src anymore.

there is no reference to src

<pre>
$ ls -l result/bin/
total 188
-r--r--r-- 1 root root  4886  1. Jan 1970  cmakeconversionrate.py
-r--r--r-- 1 root root  6513  1. Jan 1970  condition_simplifier_cache.py
-r--r--r-- 1 root root  9278  1. Jan 1970  condition_simplifier.py
-r--r--r-- 1 root root 54946  1. Jan 1970  configurejson2cmake.py
-r--r--r-- 1 root root 37268  1. Jan 1970  helper.py
-r--r--r-- 1 root root  3991  1. Jan 1970  json_parser.py
lrwxrwxrwx 1 root root    11  1. Jan 1970  **pro2cmake.py** -&gt; **qmake2cmake**
-r--r--r-- 1 root root  8156  1. Jan 1970  pro_conversion_rate.py
-r-xr-xr-x 1 root root   516  1. Jan 1970  **qmake2cmake**
-r--r--r-- 1 root root 14832  1. Jan 1970  qmake_parser.py
-r--r--r-- 1 root root  8286  1. Jan 1970  run_pro2cmake.py
-r--r--r-- 1 root root   233  1. Jan 1970  setup.py
-r--r--r-- 1 root root 16254  1. Jan 1970  special_case_helper.py
</pre>

`pro2cmake.py` is just an alias for `qmake2cmake`
since `pro2cmake.py` is the original name of the script
```
$ ./result/bin/pro2cmake.py 2>&1 | head -n 1
usage: qmake2cmake [-h] [--debug] [--debug-parser] [--debug-parse-result]

$ ./result/bin/qmake2cmake 2>&1 | head -n 1
usage: qmake2cmake [-h] [--debug] [--debug-parser] [--debug-parse-result]
```
the other *.py files in $out/bin are local dependencies of qmake2cmake
except setup.py ...
