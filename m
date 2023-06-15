From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Thu, 15 Jun 2023 13:51:04 +0000
Message-ID: <237908.rc1231051994@nixpkgs.nixlore.dev>
In-Reply-To: <237908.rc1231025511@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.rc1231025511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1231051994
X-GitHub-Login: lilyinstarlight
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

I copied this from GDM, but I'll adjust it to `builtins.storeDir`. Might as well
