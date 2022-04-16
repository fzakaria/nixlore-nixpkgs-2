From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmXX-ce: add sourcesPath parameter
Date: Sat, 16 Apr 2022 13:11:50 +0000
Message-ID: <168908.rc851626509@nixpkgs.nixlore.dev>
In-Reply-To: <168908.rc851619677@nixpkgs.nixlore.dev>
References: <168908@nixpkgs.nixlore.dev> <168908.rc851619677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168908#discussion_r851626509
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -15,8 +15,8 @@ let
>    */
>    graalvm11-ce-release-version = "22.0.0.2";
>    graalvm17-ce-release-version = "22.0.0.2";
> -  graalvm11-ce-dev-version = "22.2.0-dev-20220401_1942";
> -  graalvm17-ce-dev-version = "22.2.0-dev-20220401_1942";
> +  graalvm11-ce-dev-version = "22.2.0-dev-20220415_1945";
> +  graalvm17-ce-dev-version = "22.2.0-dev-20220415_1945";

Hm, strange. How did you run the update script? The current logic is the following:

0. currentVersion = graalvmXX-ce-version depending on platform. That means on `aarch64-darwin` it is always `graalvmXX-ce-dev-version`, while on linux it is always `graalvmXX-ce-version`.
1. newVersion = Get the latest version from https://api.github.com/repos/graalvm/graalvm-ce-builds/releases/latest or newest dev version from https://api.github.com/repos/graalvm/graalvm-ce-dev-builds/releases/latest
2. Compare `currentVersion` with `newVersion`.
3.  If the `newVersion` is newer, then update all the sources AND update the `graalvmXX-version` string in `default.nix`.

In summary, to update to a new version you just need to run `nix-shell maintainers/scripts/update.nix --argstr package graalvmXX-ce` and it will find the new version and update the sources.json. If you however, already manually updated the `graalvmXX-version` in default.nix it won't find the new version and therefore won't update the sources.json file. Now for this special case, or the case where you always want to update the version, I really like the `forceUpdate` flag.

However, I have not yet figured out how to correctly pass the forceUpdate flag:
`nix-shell maintainers/scripts/update.nix --argstr package graalvm17-ce --argstr forceUpdate true` did NOT work.
