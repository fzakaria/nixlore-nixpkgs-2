From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: fix install phase with Rust with custom target
Date: Sat, 06 Mar 2021 16:32:20 +0000
Message-ID: <115267.rc588901619@nixpkgs.nixlore.dev>
In-Reply-To: <115267.patch.ec5fb3cce8c8@nixpkgs.nixlore.dev>
References: <115267@nixpkgs.nixlore.dev> <115267.patch.ec5fb3cce8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115267#discussion_r588901619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/gnvim/default.nix b/pkgs/applications/editors/neovim/gnvim/default.nix
> @@ -31,13 +31,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>      EOF
> -  '';
>  
> -  buildPhase = ''
> -    make build
> +    # Install the binary ourselves, since the Makefile doesn't have the path
> +    # containing the target architecture
> +    sed -e "/target\/release/d" -i Makefile

This shouldn't be in prePatch but postPatch instead. Otherwise patches don't apply cleanly.
