From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authenticator: 4.1.6 -> 4.2.0
Date: Tue, 21 Mar 2023 18:56:27 +0000
Message-ID: <217069.rc1143867083@nixpkgs.nixlore.dev>
In-Reply-To: <217069.rc1142434546@nixpkgs.nixlore.dev>
References: <217069@nixpkgs.nixlore.dev> <217069.rc1142434546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217069#discussion_r1143867083
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authenticator/default.nix b/pkgs/applications/misc/authenticator/default.nix
> @@ -80,5 +78,8 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ austinbutler ];
>      platforms = lib.platforms.linux;
> +    # Fails to build on aarch64 with error
> +    # "a label can only be part of a statement and a declaration is not a statement"
> +    broken = stdenv.isLinux && stdenv.isAarch64;

Found this merged fix in GTK:
https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5516

The fix is not available in gtk 4.9.4 but I tried gtk 4.10.0 and it works!
