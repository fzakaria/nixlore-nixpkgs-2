From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ryujinx: SDL motion input doesn't work
Date: Wed, 21 Jun 2023 12:56:10 +0000
Message-ID: <230927.c1600785681@nixpkgs.nixlore.dev>
In-Reply-To: <230927@nixpkgs.nixlore.dev>
References: <230927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230927#issuecomment-1600785681
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use SDL, not evdev.
Anyway, still works today.

To test it yourself, build Dolphin with:
```
nix-build -E 'with import <nixpkgs> {}; pkgs.dolphin-emu.overrideAttrs(old: {buildInputs = old.buildInputs ++ [ SDL2 ]; cmakeFlags = old.cmakeFlags ++ [ "-DENABLE_SDL=ON" ];})'
```
