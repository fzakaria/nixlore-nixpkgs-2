From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Fri, 09 Apr 2021 20:55:35 +0000
Message-ID: <118921.rc610900124@nixpkgs.nixlore.dev>
In-Reply-To: <118921.rc610868864@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.rc610868864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r610900124
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +      dontPatchELF = true;
> +      preFixup = ''
> +        # We are not using the autoPatchelfHook, because it would make
> +        # nacl_bootstrap_helper unable to load nacl_loader:
> +        # "nacl_loader: ELF file has unreasonable e_phnum=13"
> +        interpreter="$(< "$NIX_CC/nix-support/dynamic-linker")"
> +        for f in pnacl/bin/*; do
> +          if [ -f "$f" && -x "$f" ]; then

Unfortunately, this isn't quite the same thing, as there is a subdirectory here, and it technically is "executable" (it has the x flag set)
