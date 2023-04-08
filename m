From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Sat, 08 Apr 2023 15:42:46 +0000
Message-ID: <210423.rc1161126489@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1159091016@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1159091016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1161126489
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -100,6 +103,54 @@ let
> [...]
> +        deconPath2 = deconstructPath path2;
> +      in
> +        assert assertMsg
> +        (deconPath1.root == deconPath2.root) ''
> +          ${context}: Filesystem roots must be the same for both paths, but paths with different roots were given:
> +              first argument: "${toString path1}" (root "${toString deconPath1.root}")
> +              second argument: "${toString path2}" (root "${toString deconPath2.root}")'';
> +        f deconPath1 deconPath2;

I agree.

> generic type assertions

This would perhaps be nice to have in the language, although we'd have to choose between having a static type system or slow evaluation or more infinite recursions. I won't go into more detail here.

To move this forward, I suggest removing this function, which is a non-abstraction, and use more general checks at the call sites.
