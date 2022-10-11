From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 11 Oct 2022 12:58:45 +0000
Message-ID: <177272.rc992294079@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc992283235@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc992283235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r992294079
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -113,6 +108,40 @@ let
> [...]
> +    issues ++ maintainerless;
> +  # Check whether this warning should be ignored
> +  ignoreWarning = pkg: warning:
> +    let
> +      pkgName = lib.getName pkg;
> +      # Check all pattern combinations that always apply
> +      patternMatchesThisWarningBasic = pattern:
> +        pattern == "*.*" ||

https://github.com/NixOS/nixpkgs/pull/177272#discussion_r981358796 @maralorn and I had a short discussion about this, and decided that it would be simpler to keep it out for now. Can always be added later on if needed though.

The current type description – which will show up in the error message when trying "*" – is `list of ("packageName.warningKind" or "packageName.*" or "*.warningKind" or "*.*")`, so it should be clear to users.
