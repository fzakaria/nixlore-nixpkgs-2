From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 11 Oct 2022 12:48:53 +0000
Message-ID: <177272.rc992283235@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r992283235
X-GitHub-Login: mweinelt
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

```suggestion
        pattern == "*" ||
        pattern == "*.*" ||
```

Is this covered? Because I expect people to try it.
