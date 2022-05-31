From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot rebuild NixOS with system76 kernel modules
Date: Tue, 31 May 2022 21:16:32 +0000
Message-ID: <175592.c1142647515@nixpkgs.nixlore.dev>
In-Reply-To: <175592@nixpkgs.nixlore.dev>
References: <175592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175592#issuecomment-1142647515
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I was able to get the latest version of System76 Firmware to compile with this, just make sure you delete it after the firmware makes it to the NixOS cache because you are manually overriding the version on your machine. 
```
{ pkgs, config, lib, ... }:
{
  nixpkgs = {
    overlays = [
      (self: super: {
        system76-firmware = super.system76-firmware.overrideAttrs (oldAttrs: rec {
          src = super.fetchFromGitHub {
            owner = "pop-os";
            repo = "system76-firmware";
            rev = "1.0.39";
            sha256 = "sha256-nPHBL73hmvW9z5SQjmfu+ozMXxUEajNQxNtE/V9QwZ0=";
          };
          cargoDeps = oldAttrs.cargoDeps.overrideAttrs (lib.const {
            name = "1.0.39.tar.gz";
            inherit src;
            outputHash = "sha256-a2spYRDKzn4dLWpvhYdZcFQEOvniE0k0RFPzcMgny3Q=";
          });
        });
      })
    ];
  };
}
```
