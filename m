From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Wed, 22 Nov 2023 15:25:54 +0000
Message-ID: <243671.c1822983422@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1822983422
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there currently a known working configuration that won't require me to run the VBoxClient everytime I start the system?

I'm using this module in my VBox machine configurations (with X11) as a workaround
```nix
{ config, lib, pkgs, ... }:

let

  inherit (config.boot.kernelPackages) virtualboxGuestAdditions;

  path = lib.strings.makeBinPath [
    pkgs.gnugrep
    pkgs.xorg.xorgserver.out
    pkgs.which
  ];

in

{
  config.services.xserver.displayManager.sessionCommands = ''
    PATH=${path}:$PATH  ${lib.meta.getExe' virtualboxGuestAdditions "VBoxClient"} --vmsvga
  '';
}
```
