From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: migrate to gcc12Stdenv
Date: Sun, 15 Jan 2023 21:11:35 +0000
Message-ID: <210979.rc1070690825@nixpkgs.nixlore.dev>
In-Reply-To: <210979.rc1070689758@nixpkgs.nixlore.dev>
References: <210979@nixpkgs.nixlore.dev> <210979.rc1070689758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210979#discussion_r1070690825
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23373,7 +23373,7 @@ with pkgs;
>  
>    vte = callPackage ../development/libraries/vte {
>      # Needs GCC ≥10 but aarch64 defaults to GCC 9.
> -    stdenv = clangStdenv;
> +    stdenv = if stdenv.isLinux then gcc12Stdenv else stdenv;

Restricted now to aarch64-linux.
