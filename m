From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.63 -> 0.3.63
Date: Wed, 10 Jan 2024 17:21:05 +0000
Message-ID: <207895.c1885279654@nixpkgs.nixlore.dev>
In-Reply-To: <207895@nixpkgs.nixlore.dev>
References: <207895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207895#issuecomment-1885279654
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eyJhb how can I use the spaceship jazz `<nixpkgs/nixos/modules/services/desktops/pipewire/daemon/pipewire.conf.json>` if I'm using flakes and don't have a `$NIX_PATH`? basically how can I load up the config? modulesPath or something? apologizes if this is a silly question to ask here 🙂 ; blah, nvm - I just ended up re enabling channels which would allow `<nixpkgs>` jazz

Maybe this (untested).
```nix
{ config, lib, modulesPath, ... }:

let
  defaultConfig = lib.importJSON (modulesPath + "/services/desktops/pipewire/daemon/pipewire.conf.json");
....
```
