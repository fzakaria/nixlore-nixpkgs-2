From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Wed, 01 Nov 2023 01:58:20 +0000
Message-ID: <248972.c1788280893@nixpkgs.nixlore.dev>
In-Reply-To: <248972@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#issuecomment-1788280893
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `flake.nix`

I don't use Flakes, so you may have to look up / ask in community channels about the specifics of how to do this in case it's different there, but perhaps you're lacking an overlay to add `coolercontrol` from `nixpkgs-coolercontrol`? With non-Flakes, this is prolly not perfect but evaluates & starts building everything:

```nix
let                                                                                                                      
  nixpkgs-coolercontrol-src = builtins.fetchTarball {                                                                    
    # https://github.com/codifryed/nixpkgs/tree/coolercontrol-0.17.0                                                     
    url = "https://github.com/codifryed/nixpkgs/archive/ed254575f639bc89d2b7856c603d46121f01bbc9.tar.gz";                
    sha256 = "09jkms9a4yikipmzpvmy3ybisw0chpf8zlp0ss9sch3262y72wkc";                                                     
  };                                                                                                                     
  nixpkgs-coolercontrol = import nixpkgs-coolercontrol-src { };                                                          
in {
  # ...
  imports = [
    # ...
    (nixpkgs-coolercontrol-src + "/nixos/modules/programs/coolercontrol.nix")
    # ...
  ];

  nixpkgs.overlays = [
    # Inherit `coolercontrol` attrset from coolercontrol PR
    (self: super: {
      inherit (nixpkgs-coolercontrol) coolercontrol;
    })
  ];

  programs.coolercontrol.enable = true;
```
