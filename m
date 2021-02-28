From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sun, 28 Feb 2021 21:29:22 +0000
Message-ID: <101071.rc584363759@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc583132906@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc583132906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r584363759
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -249,8 +269,35 @@ let
>      meta = apparmor-meta "kernel patches";
>    };
>  
> +  # Generate generic AppArmor rules in a file,
> +  # from the closure of given rootPaths.
> +  # To be included in an AppArmor profile like so:
> +  # include "$(apparmorRulesFromClosure {} [pkgs.hello]}"
> +  apparmorRulesFromClosure =

I've added a `nixos/tests/apparmor.nix` testing `apparmorRulesFromClosure`, by:
1. prepending a string of the relevant packages' name and version on each line,
2. sorting the lines according to these prepended strings,
3. removing the prepended strings,
4. using `diff` against the expected output.
