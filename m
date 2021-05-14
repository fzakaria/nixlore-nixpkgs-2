From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Fri, 14 May 2021 21:52:05 +0000
Message-ID: <118921.rc632825479@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc612106284@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc612106284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r632825479
X-GitHub-Login: necessarily-equal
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

The patching is not actually needed, but copying the files in the build dir prevent cmake from downloading them, so getting rid of them entirely is harder
