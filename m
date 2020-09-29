From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Tue, 29 Sep 2020 16:53:57 +0000
Message-ID: <98915.rc496893812@nixpkgs.nixlore.dev>
In-Reply-To: <98915.rc495529729@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.rc495529729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r496893812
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

I found a problem with this: the `subprocess` module hardcodes a path to bash, and if this comes first it tries to invoke host bash. Moving it to the end of `PYTHONPATH` should probably fix it.
