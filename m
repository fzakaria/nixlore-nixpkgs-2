From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Sun, 27 Sep 2020 08:20:40 +0000
Message-ID: <98915.rc495545149@nixpkgs.nixlore.dev>
In-Reply-To: <98915.rc495529561@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev> <98915.rc495529561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#discussion_r495545149
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -179,7 +176,25 @@ let
> [...]
> +        if parsed.cpu.significantByte.name == "littleEndian" then "arm" else "armeb"
> +      else parsed.cpu.name;
> +    pythonHostPlatform = "${pythonArch}-${parsed.kernel.name}-${parsed.abi.name}";
> +  in {
> +    # Python packages built through cross-compilation are always for the host platform.
> +    disallowedReferences = [ python.pythonForBuild ];
> +    # Make distutils compile extension modules against host Python
> +    _PYTHON_HOST_PLATFORM = pythonHostPlatform;

This is best put in `pkgs/development/interpreters/python/setup-hook.sh`. That contains interpreter-specific configuration when using the interpreter in a build.
