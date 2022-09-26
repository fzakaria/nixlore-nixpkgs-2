From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Mon, 26 Sep 2022 14:52:37 +0000
Message-ID: <192667.rc980135486@nixpkgs.nixlore.dev>
In-Reply-To: <192667.patch.7b4b779ead7e@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev> <192667.patch.7b4b779ead7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#discussion_r980135486
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-direnv/default.nix b/pkgs/tools/misc/nix-direnv/default.nix
> @@ -26,6 +26,9 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>      install -m500 -D direnvrc $out/share/nix-direnv/direnvrc
> +
> +    # Allows NixOS to set DIRENV_CONFIG to /run/current-system/sw/share/direnv and have direnv load this
> +    install -m500 -D direnvrc $out/share/direnv/lib/nix-direnv.sh

Could this not be a symlink?
