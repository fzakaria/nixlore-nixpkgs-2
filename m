From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sane does not offer a way to add firmware-files
Date: Fri, 05 Nov 2021 18:18:35 +0000
Message-ID: <112337.c962115445@nixpkgs.nixlore.dev>
In-Reply-To: <112337@nixpkgs.nixlore.dev>
References: <112337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112337#issuecomment-962115445
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A cleaner way would be to have a `hardware.sane.package` option but here is an alternative, that does not require re-building libreoffice.

```nix
{ pkgs, lib, ... }:
let
  mySaneBackend = pkgs.sane-backends.override {
    # expects `1300_0C26.nal` to be relative to this file
    extraFirmware = [{
      src = ./.;
      name = "1300_0C26.nal";
      backend = "epjitsu";
    }];
  };
in {
  systemd.services."saned@".serviceConfig.ExecStart = lib.mkForce "${mySaneBackend}/bin/saned";
}
```
