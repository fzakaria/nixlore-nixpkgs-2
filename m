From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 22:49:19 +0000
Message-ID: <229770.rc1185581784@nixpkgs.nixlore.dev>
In-Reply-To: <229770.rc1185559477@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.rc1185559477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1185581784
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-package/default.nix b/pkgs/build-support/dart/build-dart-package/default.nix
> @@ -0,0 +1,61 @@
> +{ lib, stdenv, fetchDartDeps, writeText, dartHooks, dart, nodejs }:
> +
> +{ pubGetScript ? "dart pub get"
> +
> +  # Output type to produce. Can be any kind supported by dart
> +  # https://dart.dev/tools/dart-compile#types-of-output
> +  # If using jit, you might want to pass some arguments to `dartJitFlags`
> +, dartOutputType ? "exe"

Thanks a lot for the feedback!

I think it makes sense doing `aot` by default, yeah:
```sh
# static
$ du -h /nix/store/vc2b4w8vlkbvahcipa2d8sp7byv9hwhd-dart-sass-1.62.1/bin/dart-sass
5.0M	/nix/store/vc2b4w8vlkbvahcipa2d8sp7byv9hwhd-dart-sass-1.62.1/bin/dart-sass
# aot
$ du -h /nix/store/qyk4nx1zn3aaaf22qay9xhcf7aan8c8h-dart-2.19.6/bin/dartaotruntime /nix/store/8823mp1vjdz58804xl860aczq5wkfh6w-dart-sass-1.62.1/share/bin/dart-sass
5.0M	/nix/store/qyk4nx1zn3aaaf22qay9xhcf7aan8c8h-dart-2.19.6/bin/dartaotruntime
4.1M	/nix/store/8823mp1vjdz58804xl860aczq5wkfh6w-dart-sass-1.62.1/share/bin/dart-sass
```

I like that `isStatic` suggestion a lot, really sweet stuff. I'll get it done in a sec
