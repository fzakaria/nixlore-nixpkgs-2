From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackbox-terminal: support sixel
Date: Mon, 06 Nov 2023 05:23:52 +0000
Message-ID: <248682.rc1382795010@nixpkgs.nixlore.dev>
In-Reply-To: <248682.rc1381353208@nixpkgs.nixlore.dev>
References: <248682@nixpkgs.nixlore.dev> <248682.rc1381353208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248682#discussion_r1382795010
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix
> @@ -62,7 +63,17 @@ stdenv.mkDerivation rec {
>    ];
>    buildInputs = [
>      gtk4
> -    vte-gtk4
> +    (vte-gtk4.overrideAttrs (old: {

sorry to jump into an other reply


>     maintain sixel patches against stable vte
those patches might not get accepted into vte derivation, then they can live in blackbox-terminal derivation

>     maintain separate unstable vte ( not in backbox-terminal but in nixpkgs)
this is most likely not to get accepted

>     wait until sixel is in stable
i think from nixpkgs point of view this is the simpler option.

people can override version of vte on their local machines all they want, but for nixpkgs it would make sense to wait unti upstream accepts those features ( eg not remove them from stable )
