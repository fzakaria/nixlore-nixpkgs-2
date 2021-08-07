From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxConfig: fix build
Date: Sat, 07 Aug 2021 23:47:09 +0000
Message-ID: <132497.rc684690836@nixpkgs.nixlore.dev>
In-Reply-To: <132497.rc683535478@nixpkgs.nixlore.dev>
References: <132497@nixpkgs.nixlore.dev> <132497.rc683535478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132497#discussion_r684690836
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21452,12 +21452,17 @@ in
> [...]
>      buildPhase = ''
> +      (
>        set -x
>        make \
>          ARCH=${stdenv.hostPlatform.linuxArch} \
>          HOSTCC=${buildPackages.stdenv.cc.targetPrefix}gcc \
>          ${makeTarget}
> +      )

Actually no, that won't work.

The goal is to contain the tracing here. When `make` fails the tracing stays on, tracing a lot of irrelevant things.

```
+ exitHandler
+ exitCode=1
+ set +e
+ '[' -n '' ']'
+ ((  1 != 0  ))
+ runHook failureHook
+ local hookName=failureHook
+ shift
+ local 'hooksSlice=failureHooks[@]'
+ local hook
+ for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
+ _eval '_callImplicitHook 0 failureHook'
+ declare -F '_callImplicitHook 0 failureHook'
+ eval '_callImplicitHook 0 failureHook'
++ _callImplicitHook 0 failureHook
++ local def=0
++ local hookName=failureHook
++ declare -F failureHook
++ type -p failureHook
++ '[' -n '' ']'
++ return 0
+ return 0
+ '[' -n '' ']'
+ exit 1
```
