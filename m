From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.taffybar: fix build
Date: Wed, 12 May 2021 11:23:09 +0000
Message-ID: <122705.rc630952657@nixpkgs.nixlore.dev>
In-Reply-To: <122705.patch.80969cc4ec0a@nixpkgs.nixlore.dev>
References: <122705@nixpkgs.nixlore.dev> <122705.patch.80969cc4ec0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122705#discussion_r630952657
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1271,6 +1271,20 @@ self: super: {
>    # Created upstream PR @ https://github.com/ghcjs/jsaddle/pull/119
>    jsaddle-webkit2gtk = appendPatch super.jsaddle-webkit2gtk ./patches/jsaddle-webkit2gtk.patch;
>  
> +  # 2021-05-12: gi-gdkpixbuf_2_0_26 fix
> +  # https://github.com/taffybar/gtk-sni-tray/pull/25
> +  gtk-sni-tray = markUnbroken (appendPatch super.gtk-sni-tray (pkgs.fetchpatch {

Please don't use `markUnbroken` in nixpkgs itself, instead remove the packages in question from `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` and run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh`.
