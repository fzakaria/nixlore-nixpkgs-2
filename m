From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Wed, 19 Jul 2023 20:44:34 +0000
Message-ID: <244358.rc1268647809@nixpkgs.nixlore.dev>
In-Reply-To: <244358.rc1268595145@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.rc1268595145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1268647809
X-GitHub-Login: fricklerhandwerk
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

Yeah right, that is nice and consistent. We may want to record that decision in the [design document](https://github.com/NixOS/nixpkgs/blob/master/lib/path/README.md). Otherwise the next person looking at that code will ask the same question.
