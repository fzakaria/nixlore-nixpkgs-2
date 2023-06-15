From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Thu, 15 Jun 2023 13:33:44 +0000
Message-ID: <237908.rc1231025511@nixpkgs.nixlore.dev>
In-Reply-To: <237908.patch.5220b6e2e03e@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.patch.5220b6e2e03e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1231025511
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,102 +1,120 @@
> [...]
> +    rm -r "$DESTDIR/etc"
> +    for o in $(getAllOutputNames); do
> +        if [[ "$o" = "debug" ]]; then continue; fi
> +        cp -a "$DESTDIR/''${!o}" "$(dirname "''${!o}")"
> +        rm -r "$DESTDIR/''${!o}"
> +    done
> +    # Ensure the DESTDIR is removed.
> +    rmdir "$DESTDIR/nix/store" "$DESTDIR/nix" "$DESTDIR"

This isn't a big deal, but technically the nix store isn't necessarily stored at `/nix/store`.
