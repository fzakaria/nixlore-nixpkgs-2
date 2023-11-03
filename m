From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackbox-terminal: support sixel
Date: Fri, 03 Nov 2023 19:46:10 +0000
Message-ID: <248682.rc1382136604@nixpkgs.nixlore.dev>
In-Reply-To: <248682.rc1381353208@nixpkgs.nixlore.dev>
References: <248682@nixpkgs.nixlore.dev> <248682.rc1381353208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248682#discussion_r1382136604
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

thank you for the link, after reading more about

- blackbox still consider sixel experimental
- blackbox doesn't require unstable vte https://gitlab.gnome.org/raggesilver/blackbox/-/blob/main/src/meson.build?ref_type=heads#L45

I feel like blackbox should keep using stable vte.

usually it would be ok for have an optional feature, but the fact that it requires different version of vte sound like bad idea.

maybe someone is willing to maintain patches against stable version of vte ?
