From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_11: init
Date: Sat, 05 Aug 2023 14:50:36 +0000
Message-ID: <247259.rc1285069950@nixpkgs.nixlore.dev>
In-Reply-To: <247259.rc1285067235@nixpkgs.nixlore.dev>
References: <247259@nixpkgs.nixlore.dev> <247259.rc1285067235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247259#discussion_r1285069950
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -0,0 +1,67 @@
> [...]
> +  preBuild = ''
> +    export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
> +  '';
> +
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/zig test --cache-dir "$(mktemp -d)" -I $src/test $src/test/behavior.zig

`mktemp` seems to be more common in nixpkgs. The impurity shouldn't matter because if the temporary directory gets to the output it should already be a bug in the nix expression.

```console
$ rg '\$TMPDIR/' | wc -l
214

$ rg  '\$\(mktemp -d' | wc -l
517
```
