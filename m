From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: add options option
Date: Thu, 24 Jun 2021 20:27:18 +0000
Message-ID: <128032.c867929544@nixpkgs.nixlore.dev>
In-Reply-To: <128032@nixpkgs.nixlore.dev>
References: <128032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128032#issuecomment-867929544
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with
```
disabledModules = [ "config/swap.nix" "tasks/filesystems.nix" "config/zram.nix" ];

imports = let
  pkgsArtturin = builtins.fetchTarball {
    url = "https://github.com/Artturin/nixpkgs/archive/90da50e9969.tar.gz";
  };
in [
  (import "${pkgsArtturin}/nixos/modules/config/swap.nix")
  (import "${pkgsArtturin}/nixos/modules/config/zram.nix")
  (import "${pkgsArtturin}/nixos/modules/tasks/filesystems.nix")
];

  swapDevices = [
    { "device" = "/swapfile"; "options" = [ "nofail" "noatime" ]; "priority" =  0; "discardPolicy" = "once"; }
  ];

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    priority = 100;
    numDevices = 4;
    swapDevices = 4;
  };
```
generated entries
```
/dev/zram0 none swap defaults,pri=100
/dev/zram1 none swap defaults,pri=100
/dev/zram2 none swap defaults,pri=100
/dev/zram3 none swap defaults,pri=100
/swapfile none swap nofail,noatime,pri=0,discard=once
```
