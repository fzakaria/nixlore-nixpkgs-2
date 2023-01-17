From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Tue, 17 Jan 2023 19:44:01 +0000
Message-ID: <209375.rc1072717992@nixpkgs.nixlore.dev>
In-Reply-To: <209375.rc1069244988@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.rc1069244988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1072717992
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
> [...]
> +        nameValuePair dec.name (joinRelPath (drop commonAncestorLength dec.components))
> +      ) deconstructed);
> +    in
> +    assert assertMsg
> +      (isAttrs paths)
> +      "lib.path.difference: The given argument is of type ${typeOf paths}, but an attribute set was expected";
> +    {
> +      inherit commonAncestor subpaths;

Let's discuss this in https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1069319503
