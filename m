From: "tbaumann" <tbaumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Tue, 07 Nov 2023 00:28:00 +0000
Message-ID: <248972.c1797079111@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1797079111
X-GitHub-Login: tbaumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is potentially totally wrong and crazy. But this is how I got it to work

```nix
  imports = [
     (inputs.nixpkgs-coolercontrol + "/nixos/modules/programs/coolercontrol.nix")
  ];
  nixpkgs.overlays = [
    (self: super: {
      coolercontrol = lib.recurseIntoAttrs (super.callPackage ( inputs.nixpkgs-coolercontrol + /pkgs/applications/system/coolercontrol) { });
    })
  ];
  programs.coolercontrol.enable = true;
```
