From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: remove pythonRecompileBytecodeHook as dependency
Date: Sun, 08 Nov 2020 18:46:51 +0000
Message-ID: <103089.rc519462251@nixpkgs.nixlore.dev>
In-Reply-To: <103089.patch.92f4183ecad6@nixpkgs.nixlore.dev>
References: <103089@nixpkgs.nixlore.dev> <103089.patch.92f4183ecad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103089#discussion_r519462251
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pexpect/default.nix b/pkgs/development/python-modules/pexpect/default.nix
> @@ -41,8 +41,4 @@ buildPythonPackage (rec {
> [...]
>      '';
>    };
> -# TODO: move into main set, this was to avoid a rebuild
> -} // lib.optionalAttrs (!isPy3k ) {
> -  # syntax error in _async module, likely intended only for Python 3.
> -  dontUsePythonRecompileBytecode = !isPy3k;
> -})
> +}

```suggestion
})
```
to fix eval
