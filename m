From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Thu, 25 Feb 2021 20:10:37 +0000
Message-ID: <101071.rc583132906@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r583132906
X-GitHub-Login: andir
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

We should have a test for this if we offer it as an API to create closures. Doesn't have to be huge but should test that
* We do not include everything
* We do include what was passed in (for etc, share, lib, ...)
