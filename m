From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 16:26:31 +0000
Message-ID: <132617.rc682773809@nixpkgs.nixlore.dev>
In-Reply-To: <132617.rc682574529@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.rc682574529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682773809
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/minimal.nix b/pkgs/build-support/mkshell/minimal.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # reference: https://github.com/NixOS/nix/blob/94ec9e47030c2a7280503d338f0dca7ad92811f5/src/nix-build/nix-build.cc#L494
> +  "stdenv" = writeTextFile rec {
> +    name = "setup";
> +    executable = true;
> +    destination = "/${name}";
> +    text = ''
> +      set -e
> +      unset PATH

What I would like to do is the following:
1. Prepend the _packages_ to the $PATH **if not pure**
2. Clear $PATH and only add _packages_ to $PATH **if pure**
> 1 & 2 match the current stdenv.mkShell 
(If in _pure_ mode, for instance, you don't have access to _nix_ CLI)

I am still looking to discover how _mkShell_ handles $PATH and do an imitation for when in pure mode.
