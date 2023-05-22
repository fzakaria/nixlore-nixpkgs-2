From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 9.8 -> 10.0
Date: Mon, 22 May 2023 09:19:38 +0000
Message-ID: <218014.rc1200236644@nixpkgs.nixlore.dev>
In-Reply-To: <218014.patch.c13e4258f6bc@nixpkgs.nixlore.dev>
References: <218014@nixpkgs.nixlore.dev> <218014.patch.c13e4258f6bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218014#discussion_r1200236644
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sagedoc.nix b/pkgs/applications/science/math/sage/sagedoc.nix
> @@ -24,15 +29,25 @@ stdenv.mkDerivation rec {
> [...]
> +    chmod -R 755 "$HOME/build"
> +    sed -i "/assert/d" "$HOME/build/sage_bootstrap/env.py"
> +    sed -i "s|sage-bootstrap-python|python3|" "$HOME/build/bin/sage-package"
> +    patchShebangs "$HOME/build/bin/sage-package"
> +    pushd "$SAGE_DOC_SRC_OVERRIDE"
> +    sed -i "s|OUTPUT_DIR=\"src/doc/|OUTPUT_DIR=\"$SAGE_DOC_SRC_OVERRIDE/|" bootstrap
> +    PATH="$HOME/build/bin:$PATH" SAGE_ROOT="${src}" ./bootstrap
> +    popd

These hacky lines are the practical downside to running the bootstrap script. I kept them contained to `sagedoc.nix`.
