From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 15 Mar 2023 06:41:04 +0000
Message-ID: <209870.rc1136595335@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1133342885@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1133342885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1136595335
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/checksum.nix b/pkgs/development/compilers/gcc/common/checksum.nix
> @@ -0,0 +1,39 @@
> [...]
> +  # `$checksum/inputs/` -- this is extremely helpful for debugging since
> +  # it's hard to get Nix to not delete the $NIX_BUILD_TOP of a successful
> +  # build.
> +  #
> +  postInstallSaveChecksumPhase = ''
> +    mv gcc/build/genchecksum gcc/build/.genchecksum-wrapped
> +    cat > gcc/build/genchecksum <<\EOF
> +    #!/bin/sh

This script never runs outside of a derivation, and the text above never winds up in a derivation output (unless I made a mistake).  Are you sure this should be `runtimeShell`?

I thought `runtimeShell` was when you needed a shell that would be invoked outside of a derivation, like writing a script into `$out`.  But maybe that's not correct.  I couldn't find an explanation of exactly when to use `runtimeShell` in the nixpkgs manual (`rg runtimeShell nixpkgs/doc`) and `all-packages.nix` doesn't have a comment near that attribute.
