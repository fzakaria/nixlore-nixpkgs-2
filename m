From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 21 Jul 2023 12:46:08 +0000
Message-ID: <177272.rc1270637118@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1270637118
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -151,12 +236,40 @@ in {
> [...]
>      warnings = lib.optionals config.warnUndeclaredOptions (
>        lib.mapAttrsToList (k: v: "undeclared Nixpkgs option set: config.${k}") config._undeclared or {}
>      );
> +
> +    assertions =
> +      # Collect the assertions from the problems.matchers.* submodules, propagate them into here
> +      lib.concatMap (matcher: matcher.assertions) config.problems.matchers
> +    ;

strange formatting?
