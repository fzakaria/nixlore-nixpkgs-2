From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: add options option
Date: Tue, 20 Jul 2021 02:59:01 +0000
Message-ID: <128032.c883013079@nixpkgs.nixlore.dev>
In-Reply-To: <128032@nixpkgs.nixlore.dev>
References: <128032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128032#issuecomment-883013079
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the type is not working currently im testing with
```
  disabledModules = [
    "config/swap.nix" 
  ];

  imports =
    let
      pkgsArtturin = builtins.fetchTarball {
        url = "https://github.com/Artturin/nixpkgs/archive/1a57503edc8cb9b7132d07c1f098cd2f13919ab9.tar.gz";
      };
    in
    [
      (import "${pkgsArtturin}/nixos/modules/config/swap.nix")
    ];

  swapDevices = [
    { "device" = "/swapfile"; "options" = [ "nofail" "noatime" ]; "priority" =  0; "discardPolicy" = "once"; }
  ];
```
no build errors but the generated entry is `/swapfile none swap defaults,pri=0,discard=once`

plesae check the force pushes
