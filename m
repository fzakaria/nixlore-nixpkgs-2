From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: fix install phase with Rust with custom target
Date: Sat, 06 Mar 2021 16:35:32 +0000
Message-ID: <115267.rc588901930@nixpkgs.nixlore.dev>
In-Reply-To: <115267.rc588901619@nixpkgs.nixlore.dev>
References: <115267@nixpkgs.nixlore.dev> <115267.rc588901619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115267#discussion_r588901930
X-GitHub-Login: minijackson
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

Thanks!
