From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Mon, 22 Feb 2021 17:48:31 +0000
Message-ID: <113661.rc580455581@nixpkgs.nixlore.dev>
In-Reply-To: <113661.rc579326519@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.rc579326519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r580455581
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/versions.nix b/lib/versions.nix
> @@ -35,15 +40,69 @@ rec {
> [...]
> +      => false
> +  */
> +  isGe = opTruncate versionAtLeast;
> +  isGt = opTruncate (flip versionOlder);
> +  isLe = opTruncate (flip versionAtLeast);
> +  isLt = opTruncate versionOlder;
> +  isEq = opTruncate preds.equal;
> +  range = low: high: preds.inter (versions.isGe low) (versions.isLe high);

The major difference is that `versionAtLeast` implements an order relation on version numbers (which is total assuming the only separator which is used is `.`), while the predicates I implement here are not order relations, they are not antisymmetric (in the sense that  both `isLe "1.1" "1.1.2"` and `isLe "1.1.2" "1.1"` are true) and `(isLe x) y` should be read as «`y` is a version which is lower or equal to `x`». Contrarily to `versionAtLeast`, its analogous `isLe` uses its first argument to determine the length to truncate so that `isLe "1.1" "1.1.2"` is true while `versionAtLeast "1.1" "1.1.2"` is false...

The main motivation is to be able to combine and read them nicely with high order function such as
- `filter`, e.g. the result of `filter (versionAtLeast "1.0") [ "1.3.1" "1.0.0" "1.0" "0.9.0" "1.0.2" ]`, which is `[ "1.0" "0.9.0" ]` is very unnatural to me, both in reading `versionAtLeast` the wrong way around and the fact that I would like `1.0.2` to be included in the output: indeed "1.0.2" is part of the family of "1.0" versions! In comparison `filter (isLe "1.0") [ "1.3.1" "1.0.0" "1.0" "0.9.0" "1.0.2" ]` reads more naturally (we keep versions that are lesser or equal to "1.0") and the outcome `[ "1.0.0" "1.0" "0.9.0" "1.0.2" ]` matches my expectations: if I wanted to filter more precisely I would give the patch version of the first argument of `isLe` instead, and if I wanted to exclude all "1.0", then I would use `isLt "1.0"`.
- `switch` (defined in this PR), for example https://github.com/NixOS/nixpkgs/blob/3daa06cc8b9cc54dd71c004c70921043dcb37105/pkgs/development/coq-modules/mathcomp/default.nix#L21-L22

EDIT: I corrected a few typos that made it difficult to understand the first paragraph... should be better now.
