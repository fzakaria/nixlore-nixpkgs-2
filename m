From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Thu, 12 Oct 2023 10:01:22 +0000
Message-ID: <257473.rc1356589423@nixpkgs.nixlore.dev>
In-Reply-To: <257473.rc1356555668@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev> <257473.rc1356555668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#discussion_r1356589423
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
> @@ -13,6 +13,7 @@
>  , nativeImageBuildArgs ? [
>      (lib.optionalString stdenv.isDarwin "-H:-CheckToolchain")
>      "-H:Name=${executable}"
> +    "-march=compatiblity"

Ah I see, I think you didn't realize that we run the builds in our CI.

If you look into the checks, you will eventually see (after `ofborg-eval` check finishes) something like:
```
babashka, babashka.passthru.tests on x86_64-linux
```
You can click in `Details` to see the build, and if you click you also go to the OfBorg Viewer interface to see more details. Example of the build with the typo:
https://logs.ofborg.org/?key=nixos/nixpkgs.257473&attempt_id=f7c7e3ce-6661-4411-ac5b-d37870f402e1

We run checks for 4 platforms: `aarch64-linux`, `x86_64-linux`, `aarch64-darwin` and `x86_64-linux`. So even if you don't have a macOS, you can see the build failures directly in the CI (it will take a while though, because the macOS CI is way slower than Linux CI).

In case it doesn't trigger the build step automatically (we extract which package to build from the commit messages, this is one of the reasons that commit messages are important BTW), you can trigger it manually by running `@ofborg build <package>`.

See more documentation about OfBorg here: https://github.com/NixOS/ofborg
