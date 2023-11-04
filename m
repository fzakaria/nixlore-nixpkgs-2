From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackbox-terminal: support sixel
Date: Sat, 04 Nov 2023 07:53:28 +0000
Message-ID: <248682.rc1382351591@nixpkgs.nixlore.dev>
In-Reply-To: <248682.rc1381353208@nixpkgs.nixlore.dev>
References: <248682@nixpkgs.nixlore.dev> <248682.rc1381353208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248682#discussion_r1382351591
X-GitHub-Login: linsui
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

Blackbox doesn't "require" the unstable vte. So currently blackbox works. But the sixel support requires unstable vte. And the official flatpak does use an unstable vte and I want to use the same vte. https://gitlab.gnome.org/raggesilver/blackbox/-/blob/main/com.raggesilver.BlackBox.json#L36

> but the fact that it requires different version of vte sound like bad idea.

Not sure what "different" means here. The version is different from the stable version but it's the same as upstream.
