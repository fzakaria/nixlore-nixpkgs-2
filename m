From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 22:51:44 +0000
Message-ID: <229770.rc1185582967@nixpkgs.nixlore.dev>
In-Reply-To: <229770.rc1185559477@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.rc1185559477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1185582967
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

Actually, hmm, I think it's better to use static builds until we get a separate dart package/output that contains only the runtime. The full derivation is reaaally big:
```sh
$ du -sh /nix/store/qyk4nx1zn3aaaf22qay9xhcf7aan8c8h-dart-2.19.6/
648M	/nix/store/qyk4nx1zn3aaaf22qay9xhcf7aan8c8h-dart-2.19.6/
```
