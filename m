From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 12:37:37 +0000
Message-ID: <132617.rc682574529@nixpkgs.nixlore.dev>
In-Reply-To: <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682574529
X-GitHub-Login: roberth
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

Clearing PATH is not always desirable. Some commands are themselves a more stable interface than the interfaces your pinned command may misuse. Nix itself is one example of this. The nix daemon protocol isn't as stable as the CLI. Some commands should not be pinned at all. For example, a web application's shell may launch the user's browser as a convenience. This should not be pinned because of the overhead of duplicating browser packages and it won't have an effect because the browser will contact the user's running instance. If it doesn't, that's even worse because now the user may unwittingly keep using a version they didn't intend to use. Or maybe it has a forward compatibility bug, etc.
