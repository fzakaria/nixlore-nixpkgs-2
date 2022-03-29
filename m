From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchpatch: add throwBool, reason, condition, path
Date: Tue, 29 Mar 2022 13:22:41 +0000
Message-ID: <166151.rc837469197@nixpkgs.nixlore.dev>
In-Reply-To: <166151.patch.45c75a4cde87@nixpkgs.nixlore.dev>
References: <166151@nixpkgs.nixlore.dev> <166151.patch.45c75a4cde87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166151#discussion_r837469197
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

We shouldn't be programming like this. (Not your fault, I know)
