From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] haskellPackages: update stackage and hackage
Date: Thu, 27 Oct 2022 21:29:01 +0000
Message-ID: <198127.rc1007396760@nixpkgs.nixlore.dev>
In-Reply-To: <198127.patch.502531cb2dbf@nixpkgs.nixlore.dev>
References: <198127@nixpkgs.nixlore.dev> <198127.patch.502531cb2dbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198127#discussion_r1007396760
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1593,6 +1593,11 @@ self: super: {
>    # 2022-09-19: https://github.com/haskell/haskell-language-server/issues/3200
>    hls-refactor-plugin = dontCheck super.hls-refactor-plugin;
>  
> +  # 2022-10-27: implicit-hie 0.1.3.0 needs a newer version of Cabal-syntax.
> +  implicit-hie = assert self.Cabal-syntax.version == "3.6.0.0"; super.implicit-hie.override {

This is going to break in 9.4 (and 9.2?) where `Cabal-syntax` is bundled with GHC.
