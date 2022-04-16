From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmXX-ce: add sourcesPath parameter
Date: Sat, 16 Apr 2022 13:21:13 +0000
Message-ID: <168908.rc851627293@nixpkgs.nixlore.dev>
In-Reply-To: <168908.rc851619677@nixpkgs.nixlore.dev>
References: <168908@nixpkgs.nixlore.dev> <168908.rc851619677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168908#discussion_r851627293
X-GitHub-Login: thiagokokada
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

> Hm, strange. How did you run the update script? The current logic is the following:

`nix-shell maintainers/scripts/update.nix --argstr package graalvm17-ce` after changing the value of the `forceUpdate` flag in the code to `true`.

> However, I have not yet figured out how to correctly pass the forceUpdate flag:
nix-shell maintainers/scripts/update.nix --argstr package graalvm17-ce --argstr forceUpdate true did NOT work.

Yeah, this doesn't work sadly. It doesn't seem that `maintainers/scripts/update.nix` has any way to pass a custom flag to it (I think it is doable to do it though, but it will need some changes on it I think).

Changing the value manually is ugly, but works fine for now.
