From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Mon, 02 Oct 2023 21:49:59 +0000
Message-ID: <162871.c1743819572@nixpkgs.nixlore.dev>
In-Reply-To: <162871@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#issuecomment-1743819572
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I got this printer and interested to get it working. I copied your file and tried to import `default.nix` in `configuration.nix` but it return `[error](error: anonymous function at /etc/nixos/brother/default.nix:1:1 called with unexpected argument 'config')`.
I'm new to nixos. I followed [this guide](https://nixos.org/manual/nixos/stable/#sec-importing-modules). I'm not sure if I can do that with this module...
```nix
{ config, pkgs, ... }:

let
  unstable = import <nixos-unstable> { config.allowUnfree = true; };
in
{
  imports =
    [ # Include the results of the hardware scan.
      <nixos-hardware/framework>
      ./hardware-configuration.nix
      ./brother/default.nix
    ];

  # Bootloader.
...
```
