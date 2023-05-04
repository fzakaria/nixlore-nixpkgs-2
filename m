From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Thu, 04 May 2023 22:06:07 +0000
Message-ID: <229770.rc1185559477@nixpkgs.nixlore.dev>
In-Reply-To: <229770.r1413983049@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.r1413983049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1185559477
X-GitHub-Login: kira-bruneau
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

I have very limited knowledge about dart (all of it comes from building `dart-sass-embedded` from source), but now that this is supporting AOT builds, should it be the default?

The standalone exe build will embed a copy of dart, which seems a bit redundant in the context of a package manager like Nix.
