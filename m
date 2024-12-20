From: "adamzwakk" <adamzwakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Vuescan
Date: Fri, 20 Dec 2024 04:22:05 +0000
Message-ID: <217996.c2556258108@nixpkgs.nixlore.dev>
In-Reply-To: <217996@nixpkgs.nixlore.dev>
References: <217996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217996#issuecomment-2556258108
X-GitHub-Login: adamzwakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have VueScan fully working with the above script (thanks!) however I can't get it to detect my Epson V600 scanner despite me adding
```
{ pkgs, ... }:
let
  vuescan = pkgs.callPackage ./vuescan.nix { };
in {
    # Scanner
    hardware.sane.enable = true;
    hardware.sane.extraBackends = [ pkgs.epkowa ];

    services.udev.packages = [ vuescan ]; # important for vuescan to be able to identify scanners
    environment.systemPackages = [ vuescan ];

}
```

Strangely, I can scan images through `scanimage` just fine, so I don't think it's a driver issue. Anyone have any ideas?
