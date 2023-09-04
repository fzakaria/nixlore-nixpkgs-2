From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Mon, 04 Sep 2023 08:37:52 +0000
Message-ID: <253218.rc1314617331@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1314553720@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1314553720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1314617331
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper-tools.nix b/pkgs/games/prismlauncher/wrapper-tools.nix
> @@ -0,0 +1,65 @@
> +{ makeSetupHook, writeScript, writeText, runtimeShell }:
> +let
> +  hookScript = writeScript "wrapper-tools-setup-hook.in" ''
> +    #!@shell@

Just for the checks? I chose `writeScript` very intentionally so that it is clear that `@shell@` is replaced *in this file*. Because there is also `@program@`, and I wanted to draw attention to that.

`writeShellApplication` also uses several flags which ought to be set in the derivation itself.
```
set -o errexit
set -o nounset
set -o pipefail
```

We don't want breakages. The design of this was copied from [`makeShellWrapper`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L1262-L1272) and [`make-wrapper.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh). Indeed, those do have their own checks, so if you think it is truly necessary (remember, costs evaluation time) we can add the tests. I'd be happy to.

I disagree that it is necessary however, because we can always use ShellCheck.
