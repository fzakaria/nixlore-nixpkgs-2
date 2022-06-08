From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Wed, 08 Jun 2022 14:06:33 +0000
Message-ID: <176464.rc892428791@nixpkgs.nixlore.dev>
In-Reply-To: <176464.rc891916302@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.rc891916302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r892428791
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrappers/g-ir-compiler.sh b/pkgs/development/libraries/gobject-introspection/wrappers/g-ir-compiler.sh
> @@ -0,0 +1,9 @@
> +#! @bash@
> +# shellcheck shell=bash
> +
> +# try to check if we're in a nix build
> +if [ -n "${name:-}" ]; then

To detect whether its in a nix build 

I guess it's not needed since this derivation won't be on the cross host but only in buildPackages while cross compiling
