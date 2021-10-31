From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_polkit:_0.119_=E2=86=92_0.120?=
Date: Sun, 31 Oct 2021 00:23:54 +0000
Message-ID: <143834.rc739736468@nixpkgs.nixlore.dev>
In-Reply-To: <143834.patch.527b98a125d3@nixpkgs.nixlore.dev>
References: <143834@nixpkgs.nixlore.dev> <143834.patch.527b98a125d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143834#discussion_r739736468
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -69,45 +140,39 @@ stdenv.mkDerivation rec {
> [...]
> +    rm --recursive "${DESTDIR}${system}"/*
> +    rmdir --parents --ignore-fail-on-non-empty "${DESTDIR}${system}"
> +    for o in $outputs; do
> +        rsync --archive "${DESTDIR}/''${!o}" "$(dirname "''${!o}")"
> +        rm --recursive "${DESTDIR}/''${!o}"
> +    done
> +    # Ensure the DESTDIR is removed.
> +    rmdir "${DESTDIR}/nix/store" "${DESTDIR}/nix" "${DESTDIR}"

Should probably use builtins.storeDir here
