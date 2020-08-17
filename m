From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.qiskit: 0.19.6 -> 0.20.0 & update components
Date: Mon, 17 Aug 2020 20:11:41 +0000
Message-ID: <95713.rc471748731@nixpkgs.nixlore.dev>
In-Reply-To: <95713.patch.c0f2898bb3ad@nixpkgs.nixlore.dev>
References: <95713@nixpkgs.nixlore.dev> <95713.patch.c0f2898bb3ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95713#discussion_r471748731
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/retworkx/default.nix b/pkgs/development/python-modules/retworkx/default.nix
> @@ -1,62 +1,65 @@
> [...]
> -    inherit pname version format;
> -    inherit (wheel-args) python sha256;
> -    abi = if pythonOlder "3.8" then "${wheel-args.python}m" else wheel-args.python;
> -    platform = "manylinux2010_x86_64"; # i686, aarch64, and ppc64 also available, restricting to x86 for simplicity
> -  };
> +  propagatedBuildInputs = [ python3 ];
> +
> +  nativeBuildInputs = [ pipInstallHook maturin ];

```suggestion
  nativeBuildInputs = [ pipInstallHook maturin  pip ];
```
```
error: build of '/nix/store/lchz92l48c5spy3arjh3grwdjal364ay-retworkx-0.4.0.drv' on 'ssh://build' failed: builder for '/nix/store/lchz92l48c5spy3arjh3grwdjal364ay-retworkx-0.4.0.drv' failed with exit code 1
builder for '/nix/store/lchz92l48c5spy3arjh3grwdjal364ay-retworkx-0.4.0.drv' failed with exit code 1; last 10 log lines:
     Compiling indoc v0.3.6
     Compiling numpy v0.11.0
     Compiling retworkx v0.4.0 (/build/source)
      Finished release [optimized] target(s) in 21.20s
  📦 Built wheel for CPython 3.7m to /build/source/target/wheels/retworkx-0.4.0-cp37-cp37m-linux_x86_64.whl
  installing
  Executing pipInstallPhase
  /build/source/dist /build/source
  /nix/store/9hdzs3g6rb76grwzlsbxyxwxg2n0fl4a-python3-3.7.8/bin/python3.7: No module named pip
  builder for '/nix/store/lchz92l48c5spy3arjh3grwdjal364ay-retworkx-0.4.0.drv' failed with exit code 1
```
