From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tela-icon-theme: more changes to change the hash
Date: Sun, 02 May 2021 20:21:23 +0000
Message-ID: <121534.rc624749759@nixpkgs.nixlore.dev>
In-Reply-To: <121534.patch.134c68a411fb@nixpkgs.nixlore.dev>
References: <121534@nixpkgs.nixlore.dev> <121534.patch.134c68a411fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121534#discussion_r624749759
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/tela-icon-theme/default.nix b/pkgs/data/icons/tela-icon-theme/default.nix
> @@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
>  
>    dontDropIconThemeCache = true;
>  
> +  # These fixup steps are slow and unnecessary.

In particular: hydra workers tend to be overcontended on disk I/O anyway, so reducing it is helpful, including full-output-scans for packages with many many files, like this one.
