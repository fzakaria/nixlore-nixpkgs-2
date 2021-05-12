From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.taffybar: fix build
Date: Wed, 12 May 2021 12:38:03 +0000
Message-ID: <122705.rc631001046@nixpkgs.nixlore.dev>
In-Reply-To: <122705.patch.c46059f732af@nixpkgs.nixlore.dev>
References: <122705@nixpkgs.nixlore.dev> <122705.patch.c46059f732af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122705#discussion_r631001046
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/taffybar/default.nix b/pkgs/applications/window-managers/taffybar/default.nix
> @@ -15,5 +15,13 @@ in stdenv.mkDerivation {
> [...]
>    '';
>  
> -  inherit (haskellPackages.taffybar) meta;
> +  # For hacking purposes
> +  passthru.env = taffybarEnv;
> +
> +  meta = taffybar.meta // {
> +    maintainers = with lib.maintainers; [ rvl ];

It'd be preferrable if you added yourself in `haskellPackages` already: You can do that by adding an to `package-maintainers` in `pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml` (and rerunning `./maintainers/scripts/haskell/regenerate-haskell-packages.nix`).
