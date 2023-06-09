From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvfetcher: fix dependencies
Date: Fri, 09 Jun 2023 15:52:08 +0000
Message-ID: <236668.rc1224480652@nixpkgs.nixlore.dev>
In-Reply-To: <236668.patch.bed41135a0ba@nixpkgs.nixlore.dev>
References: <236668@nixpkgs.nixlore.dev> <236668.patch.bed41135a0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236668#discussion_r1224480652
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -967,8 +967,8 @@ self: super: builtins.intersectAttrs super {
>          wrapProgram "$out/bin/nvfetcher" --prefix 'PATH' ':' "${
>            pkgs.lib.makeBinPath [
>              pkgs.nvchecker
> -            pkgs.nix-prefetch
> -            pkgs.nix-prefetch-docker

I believe `nix-prefetch-docker` is still required.
