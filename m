From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: enable strictDeps in bootstrap packages
Date: Sun, 22 May 2022 13:52:18 +0000
Message-ID: <173909.rc878865373@nixpkgs.nixlore.dev>
In-Reply-To: <173909.rc878863090@nixpkgs.nixlore.dev>
References: <173909@nixpkgs.nixlore.dev> <173909.rc878863090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173909#discussion_r878865373
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/bison/default.nix b/pkgs/development/tools/parsing/bison/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>    # Otherwise tests fail due to incorrect unicode symbol oconversion.
>    configurePlatforms = [ "build" "host" ];
>  
> +  # there's a /bin/sh shebang in bin/yacc which when no strictDeps is patched with the build stdenv shell
> +  # however when cross-compiling it would still be patched with the build stdenv shell which would be wrong
> +  # cannot add bash to buildInputs due to infinite recursion
> +  strictDeps = stdenv.hostPlatform != stdenv.buildPlatform;

```
$ nix build ".#bison"
bison> /nix/store/nmca9y3m39hypn342bwzwm6c4yd5y9lp-bootstrap-stage1-stdenv-linux/setup: line 528: source: /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/bash: cannot execute binary file
note: keeping build directory '/comp-temp/nix-build-bison-3.8.2.drv-4'
error: builder for '/nix/store/xgmr7z154q3fmbkyr97m0na9jcyjvixf-bison-3.8.2.drv' failed with exit code 126;
       last 1 log lines:
       > /nix/store/nmca9y3m39hypn342bwzwm6c4yd5y9lp-bootstrap-stage1-stdenv-linux/setup: line 528: source: /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/bash: cannot execute binary file
       For full logs, run 'nix log /nix/store/xgmr7z154q3fmbkyr97m0na9jcyjvixf-bison-3.8.2.drv'.
```

https://github.com/NixOS/nixpkgs/blob/7283d3942f7947949a131cfa81e5fd0688af3de3/pkgs/stdenv/generic/setup.sh#L515
