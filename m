From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Mon, 26 Sep 2022 11:57:10 +0000
Message-ID: <192667.rc979917333@nixpkgs.nixlore.dev>
In-Reply-To: <192667.rc979811832@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev> <192667.rc979811832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#discussion_r979917333
X-GitHub-Login: bbenne10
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

I think that, given that direnv already reads `${XDG_CONFIG_HOME:-$HOME/.config}/direnv/lib/*.sh` it makes perfect sense for it to read the equivalent system directory, does it not?
