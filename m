From: "slipher" <slipher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Tue, 13 Apr 2021 03:47:23 +0000
Message-ID: <118921.rc612106284@nixpkgs.nixlore.dev>
In-Reply-To: <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r612106284
X-GitHub-Login: slipher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,174 @@
> [...]
> +    };
> +    dontPatchELF = true;
> +    preFixup = ''
> +      # We are not using the autoPatchelfHook, because it would make
> +      # nacl_bootstrap_helper unable to load nacl_loader:
> +      # "nacl_loader: ELF file has unreasonable e_phnum=13"
> +      interpreter="$(< "$NIX_CC/nix-support/dynamic-linker")"
> +      for f in pnacl/bin/*; do

Why do you need to patch this stuff? The PNaCl build toolchain shouldn't be required since you aren't building gamelogic.
