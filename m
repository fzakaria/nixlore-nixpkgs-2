From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackbox-terminal: support sixel
Date: Sun, 05 Nov 2023 06:52:52 +0000
Message-ID: <248682.rc1382517656@nixpkgs.nixlore.dev>
In-Reply-To: <248682.rc1381353208@nixpkgs.nixlore.dev>
References: <248682@nixpkgs.nixlore.dev> <248682.rc1381353208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248682#discussion_r1382517656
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

ok, i see they removed sixel support from stable branch
```
commit e0720853f59ebf54e022b4cd164de2d9b8a21fc1
Author: Christian Persch <chpe@src.gnome.org>
Date:   Sat Aug 5 19:29:08 2023 +0200

    all: Remove SIXEL support from stable branch
```
options in no particular order

- stick with current approach in this PR, but make it optional so that default blackbox-terminal less likely to have broken build
- maintain separate unstable vte derivations that is different from stable vte, therefore also less likely to break
- wait until sixel support is in stable so that we only maintain one version of vte

also, if its unclear to what type of breakages I'm referring to. I picked a first commit after removal of sixel and tried applying it on top of 3c8f66be867aca6656e4109ce880b6ea7431b895 and it failed to apply.  This is the most obvious breakage , but essentially any change made to vte derivation might not work with version of vte in this PR.
