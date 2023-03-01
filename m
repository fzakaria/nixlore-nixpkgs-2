From: "wesleyjrz" <wesleyjrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kb: init at 0.1.7
Date: Wed, 01 Mar 2023 12:45:39 +0000
Message-ID: <218509.rc1121669574@nixpkgs.nixlore.dev>
In-Reply-To: <218509.rc1118187361@nixpkgs.nixlore.dev>
References: <218509@nixpkgs.nixlore.dev> <218509.rc1118187361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218509#discussion_r1121669574
X-GitHub-Login: wesleyjrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kb/default.nix b/pkgs/tools/misc/kb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    colored
> +    toml
> +    attrs
> +    gitpython
> +  ];
> +
> +  nativeCheckInputs = [ python3Packages.pytest ];

> This is the preferred way to run pytest, but I ran into this error
> 
> ```
> ERROR: usage: pytest [options] [file_or_dir] [file_or_dir] [...]
> pytest: error: unrecognized arguments: --cov=kb --cov-report
>   inifile: /build/source/setup.cfg
>   rootdir: /build/source
> ```

same here.

```
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --cov=kb --cov-report
  inifile: /build/source/setup.cfg
  rootdir: /build/source
```

btw, how do I find documentation for these options?  I always read other people packages and try to make it work by myself.
