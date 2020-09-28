From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Mon, 28 Sep 2020 05:43:21 +0000
Message-ID: <98915.rc495700086@nixpkgs.nixlore.dev>
In-Reply-To: <98915.rc495529729@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.rc495529729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r495700086
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -179,7 +176,25 @@ let
> [...]
> +    # Python packages built through cross-compilation are always for the host platform.
> +    disallowedReferences = [ python.pythonForBuild ];
> +    # Make distutils compile extension modules against host Python
> +    _PYTHON_HOST_PLATFORM = pythonHostPlatform;
> +    _PYTHON_SYSCONFIGDATA_NAME = "_sysconfigdata__${parsed.kernel.name}_${pythonHostPlatform}";
> +    # Allow host Python's sysconfigdata to be imported
> +    preBuild = ''
> +      export PYTHONPATH="${python}/lib/${python.libPrefix}:$PYTHONPATH"

I think it is safe to add this path to `PYTHONPATH` because all the native modules have platform specific suffixes, which cpython seems to use to decide which to load. That's how `cryptography` is able to work with both host and build `cffi` on `PYTHONPATH`.
