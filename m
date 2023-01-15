From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: migrate to gcc12Stdenv
Date: Sun, 15 Jan 2023 21:05:02 +0000
Message-ID: <210979.rc1070689758@nixpkgs.nixlore.dev>
In-Reply-To: <210979.patch.cd3c3d9601d9@nixpkgs.nixlore.dev>
References: <210979@nixpkgs.nixlore.dev> <210979.patch.cd3c3d9601d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210979#discussion_r1070689758
X-GitHub-Login: vcunat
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

Why not a longer condition, e.g. like the one above?  I mean, if the comment is the reason, why override in the typical x86_64-linux case?
