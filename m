From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Wed, 19 Jul 2023 19:49:43 +0000
Message-ID: <244358.rc1268600813@nixpkgs.nixlore.dev>
In-Reply-To: <244358.rc1268595145@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.rc1268595145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1268600813
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -271,6 +271,51 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +      (isPath path)
> +      "lib.path.splitRoot: Argument is of type ${typeOf path}, but a path was expected";
> +    let
> +      deconstructed = deconstructPath path;
> +    in {
> +      root = deconstructed.root;
> +      subpath = joinRelPath deconstructed.components;
> +    };

In https://github.com/NixOS/nixpkgs/pull/238013 we agreed to make `removePrefix` return a subpath. It should also be subpath here for similar reasons. It fits nicely into the rest of the library, because we can just say that `append root subpath == path`. Otherwise this function would be the only oddball returning path components as a list.

I also like to think of [`lib.path.subpath.components`](https://github.com/NixOS/nixpkgs/pull/242695) being the only bridge out of the path/subpath world into the list world, where you can then use all of the `lib.lists` functions (such as [`commonPrefix`](https://github.com/NixOS/nixpkgs/pull/243520)), while `lib.path.subpath.join` is a way back from lists to subpaths (though maybe we should also have `lib.path.subpath.fromComponents` that does almost the same).
