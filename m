From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackbox-terminal: support sixel
Date: Sun, 05 Nov 2023 09:06:53 +0000
Message-ID: <248682.rc1382527336@nixpkgs.nixlore.dev>
In-Reply-To: <248682.rc1381353208@nixpkgs.nixlore.dev>
References: <248682@nixpkgs.nixlore.dev> <248682.rc1381353208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248682#discussion_r1382527336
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

1) yes, that would mean by default to use stable vte
2) I mean for nixpkgs to maintain two versions of vte. If by  "vendoring"  you mean for backbox-terminal have a full copy of vte derivation, then no, that's not what I meant


one more note about option 1), it would be better instead of sixel option to change version of vte, but instead apply sixel patches to current stable version. 

this makes me reconsider options into

- maintain sixel patches against stable vte
- maintain separate unstable vte ( not in backbox-terminal but in nixpkgs) 
- wait until sixel is in stable
