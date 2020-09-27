From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Sun, 27 Sep 2020 08:26:37 +0000
Message-ID: <98915.rc495545762@nixpkgs.nixlore.dev>
In-Reply-To: <98915.rc495529729@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.rc495529729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r495545762
X-GitHub-Login: FRidh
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

These indeed belong in the setup hook.

But, adding the host `lib/pythonx.y` to `PYTHONPATH` seems tricky, especially prefixing it because it also includes other native modules. Would it be wiser to copy the `_sysconfigdata__*.py` to another derivation/output and adding only that one?
