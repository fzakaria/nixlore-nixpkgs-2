From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchpatch: add throwBool, reason, condition, path
Date: Tue, 29 Mar 2022 13:53:24 +0000
Message-ID: <166151.rc837505704@nixpkgs.nixlore.dev>
In-Reply-To: <166151.rc837469197@nixpkgs.nixlore.dev>
References: <166151@nixpkgs.nixlore.dev> <166151.rc837469197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166151#discussion_r837505704
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -27,57 +31,63 @@ let
> [...]
> +        exit 1
> +      fi
> +    '' + lib.optionalString revert ''
> +      ${patchutils}/bin/interdiff "$out" /dev/null > "$tmpfile"
> +      mv "$tmpfile" "$out"
> +    '' + postFetch;
> +  } // builtins.removeAttrs args [
> +    "relative" "stripLen" "extraPrefix" "excludes" "includes" "revert" "postFetch" "reason" "throwBool" "condition" "path"

Everything that's already separate.
Example: packages and package sets. If I create a new package `foo`, I don't have to add `remoteAttrs args ["foo"]` to `callPackage`.
Something that's not been done yet: a `mkDerivation` that doesn't try to forward _every_ argument to the builder as an environment variable / drvAttr. I've seen the structured attrs PR contain what seems to be something of a fix for this, but that seems to be too good to be true.
