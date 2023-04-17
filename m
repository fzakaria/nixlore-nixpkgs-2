From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Mon, 17 Apr 2023 05:08:05 +0000
Message-ID: <201027.rc1168169469@nixpkgs.nixlore.dev>
In-Reply-To: <201027.patch.89bb0ed91bd5@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.patch.89bb0ed91bd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1168169469
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -115,7 +115,16 @@ in
>  builtins.foldl'
>    (prev: package:
>    if packageOverrideRepository ? ${package.name}
> -  then prev.overrideAttrs packageOverrideRepository.${package.name}
> +  then
> +    prev.overrideAttrs
> +      (packageOverrideRepository.${package.name} {
> +        inherit (package)

The whole `package` attribute is actually inherited here, but I list the attribute names explicitly for a couple of reasons.

1. If the format of `dart pub deps --json` [changes](https://github.com/dart-lang/pub/commits/master/lib/src/command/deps.dart) (which is unlikely as the `dart pub deps` output doesn't change much in general, and `--json` hasn't changed since its initial implementation in March 2021), evaluation will fail once in a consistent place
2. It makes the available metadata attributes clear
