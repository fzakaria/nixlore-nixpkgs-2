From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optionalAttrs instead of 'then {}'
Date: Tue, 13 Jun 2023 21:14:01 +0000
Message-ID: <235924.rc1228703999@nixpkgs.nixlore.dev>
In-Reply-To: <235924.rc1228692450@nixpkgs.nixlore.dev>
References: <235924@nixpkgs.nixlore.dev> <235924.rc1228692450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235924#discussion_r1228703999
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules-obsolete/quicklisp-to-nix-overrides.nix b/pkgs/development/lisp-modules-obsolete/quicklisp-to-nix-overrides.nix
> @@ -4,8 +4,7 @@ let
>    skipBuildPhase = x: {
>      overrides = y: ((x.overrides y) // { buildPhase = "true"; });
>    };
> -  multiOverride = l: x: if l == [] then {} else
> -    ((builtins.head l) x) // (multiOverride (builtins.tail l) x);
> +  multiOverride = l: x: pkgs.lib.optionalAttrs (l != []) ((builtins.head l) x) // (multiOverride (builtins.tail l) x);

OK I guess, though I really suspect that that if-then-else version was more readable.  Also supported by getting several +1 reviews without noticing that the new code parses wrong.  (_copied this from chat, for reference_)
