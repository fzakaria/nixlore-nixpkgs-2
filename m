From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.hepunits: init at 2.2.0
Date: Wed, 30 Mar 2022 05:43:43 +0000
Message-ID: <166299.rc838138509@nixpkgs.nixlore.dev>
In-Reply-To: <166299.rc837997402@nixpkgs.nixlore.dev>
References: <166299@nixpkgs.nixlore.dev> <166299.rc837997402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166299#discussion_r838138509
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/particle/default.nix b/pkgs/development/python-modules/particle/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    deprecated
> +    hepunits
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-benchmark
> +    pytest-cov

> we don't want to use resources for benchmarks or generate cov reports.

But otherwise the build fails:

```
         > ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
         > __main__.py: error: unrecognized arguments: --benchmark-disable
         >   inifile: /build/particle-0.20.1/pyproject.toml
         >   rootdir: /build/particle-0.20.1
```
