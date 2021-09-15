From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] X11 fractional scaling patch for gnome-control-center and mutter #137549
Date: Wed, 15 Sep 2021 18:47:09 +0000
Message-ID: <137556.c920288946@nixpkgs.nixlore.dev>
In-Reply-To: <137556@nixpkgs.nixlore.dev>
References: <137556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137556#issuecomment-920288946
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the meantime you can use a overlay to apply these patches
```nix
nixpkgs.overlays = [
  (self: super: {
    gnome = super.gnome.overrideScope' (gself: gsuper: {
      mutter = gsuper.mutter.overrideAttrs (oldAttrs: {
        patches = oldAttrs.patches ++ [
          # https://salsa.debian.org/gnome-team/mutter/-/blob/ubuntu/master/debian/patches/x11-Add-support-for-fractional-scaling-using-Randr.patch
          (super.fetchpatch {
            url = "https://salsa.debian.org/gnome-team/mutter/-/raw/91d9bdafd5d624fe1f40f4be48663014830eee78/debian/patches/x11-Add-support-for-fractional-scaling-using-Randr.patch";
            sha256 = "m6PKjVxhGVuzsMBVA82UyJ6Cb1s6SMI0eRooa+F2MY8=";
          })
      ];
    });
      gnome-control-center = gsuper.gnome-control-center.overrideAttrs (oldAttrs: {
        patches = oldAttrs.patches ++ [
          # https://salsa.debian.org/gnome-team/gnome-control-center/-/blob/ubuntu/master/debian/patches/ubuntu/display-Support-UI-scaled-logical-monitor-mode.patch
          (super.fetchpatch {
            url = "https://salsa.debian.org/gnome-team/gnome-control-center/-/raw/f185f33fb200cc963c062c7a82920a085f696978/debian/patches/ubuntu/display-Support-UI-scaled-logical-monitor-mode.patch";
            sha256 = "XBMD0chaV6GGg3R9/rQnsBejXspomVZz/a4Bvv/AHCA=";
          })
          # https://salsa.debian.org/gnome-team/gnome-control-center/-/blob/ubuntu/master/debian/patches/ubuntu/display-Allow-fractional-scaling-to-be-enabled.patch
          (super.fetchpatch {
            url = "https://salsa.debian.org/gnome-team/gnome-control-center/-/raw/f185f33fb200cc963c062c7a82920a085f696978/debian/patches/ubuntu/display-Allow-fractional-scaling-to-be-enabled.patch";
            sha256 = "Pm6PTmsL2bW9JAHD1u0oUEqD1PCIErOlcuqlwvP593I=";
          })
        ];
      });
    });
})
``` 
just add this to your configuration.nix
