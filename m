From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Make boostrapping more orthodox and don't rely on splicing
Date: Thu, 22 Apr 2021 22:42:08 +0000
Message-ID: <119922.rc618789901@nixpkgs.nixlore.dev>
In-Reply-To: <119922.rc618756939@nixpkgs.nixlore.dev>
References: <119922@nixpkgs.nixlore.dev> <119922.rc618756939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119922#discussion_r618789901
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -13,18 +14,37 @@ let
> [...]
> +  # splicing is jank and causes a number of bootstrapping infinite recursions
> +  # if one is not careful. Pulling deps out of the right package set directly
> +  # side-steps splicing entirely and avoids those footguns.
> +  #
> +  # For non-bootstrap-critical packages, we might as well use `callPackage` for
> +  # consistency with everything else, and maybe put in separate files too.
>  
>    mkDerivation = lib.makeOverridable (attrs: let

I removed the `netbsd = ..` and just went to `in lib.makeScopeWithSplicing`. I think this makes it close enough that I rather just cheat :).

(it also had the side effect of forcing me to use `self`, which is good.)
