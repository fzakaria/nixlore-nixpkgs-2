From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Mon, 22 Jun 2020 21:20:31 +0000
Message-ID: <91279.rc443833036@nixpkgs.nixlore.dev>
In-Reply-To: <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.patch.356cd30269fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r443833036
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1506,4 +1506,55 @@ self: super: {
> [...]
>  
> +  # hasn't bumped upper bounds
> +  floskell = markUnbroken (dontCheck (doJailbreak super.floskell));
> +
> +  # hasn't bumped upper bounds
> +  monad-dijkstra = markUnbroken (dontCheck (doJailbreak super.monad-dijkstra));
> +
> +  # packages with the right version, required for haskell-language-server

For getting packages with the right version, you should pin those in `configuration-hackage2nix.yaml` in the extra-packages list.

Then they would automatically be added to hackage-packages.nix when hackage2nix is run.

You can run hackage2nix yourself by cloning https://github.com/nixos/cabal2nix and using the regenerate-nixpkgs.sh script. (Please tell me if the documentation in the script is unclear.)
