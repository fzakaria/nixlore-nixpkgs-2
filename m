From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 12:43:28 +0000
Message-ID: <132617.rc682578774@nixpkgs.nixlore.dev>
In-Reply-To: <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682578774
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/minimal.nix b/pkgs/build-support/mkshell/minimal.nix
> @@ -0,0 +1,47 @@
> [...]
> +    #!${bash}/bin/bash
> +    echo
> +    echo "This derivation is not meant to be built, aborting";
> +    echo
> +    exit 1
> +  '';
> +
> +  system = builtins.currentSystem;

Despite this "derivation"'s single use case, it's preferable to take `system` from Nixpkgs rather than the builtin. Just add it as a parameter at the top of the file to get it. That way, we set a good example. (People will read this file, including novices)
