From: "kelszo" <kelszo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Vuescan
Date: Sun, 19 Mar 2023 14:25:43 +0000
Message-ID: <217996.c1475276057@nixpkgs.nixlore.dev>
In-Reply-To: <217996@nixpkgs.nixlore.dev>
References: <217996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217996#issuecomment-1475276057
X-GitHub-Login: kelszo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amnnku 
You can simply copy the code from [vuescan.nix](https://github.com/evax/nixpkgs/blob/a3dca373557f838d7a017e276ec57ec466029270/pkgs/applications/graphics/vuescan/default.nix) into a vuescan.nix (and update the installPhase as above) file that you place wherever you want in your config folder.

Then in your config do something like this:
```nixos
{ pkgs, ... }:
let
  vuescan = pkgs.callPackage ./path_to/vuescan.nix { };
in {
    services.udev.packages = [ vuescan ]; # important for vuescan to be able to identify scanners
    environment.systemPackages = [ vuescan ];
}
```

I find this the most simple approach. Hope this helps!
