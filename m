From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 00:17:29 +0000
Message-ID: <108625.c755791560@nixpkgs.nixlore.dev>
In-Reply-To: <108625@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#issuecomment-755791560
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following configuration:

```nix
let
    redshiftModuleRefactor = fetchTarball {
    url = "https://github.com/thiagokokada/nixpkgs/archive/1bea263ca0937e4d7dd08b85545a2426223c7a79.tar.gz";
    sha256 = "0gawqndyj2n23mhsp93rlacrfb8x86rr6hd7d9waknh6fpqbnixr";
  };
in{
  # Backport module from unstable.
  imports = [
    "${redshiftModuleRefactor}/nixos/modules/services/x11/redshift.nix"
  ];

  disabledModules = [
    "services/x11/redshift.nix"
  ];

  location = {
    latitude = -23.5;
    longitude = -46.6;
  };

  services = {
    redshift = {
      enable = true;
      temperature = {
        day = 5500;
        night = 3700;
      };
      gamma = {
        day = 1.0;
        night = 0.8;
      };
      package = pkgs.unstable.gammastep;
      executable = "/bin/gammastep-indicator";
    };
  };
}
```

I had the following result:

```sh
~
❯ systemctl cat --user redshift.service     
# /nix/store/8bxr1gi8y9qa8ya4qya88vx97mzdm6g3-unit-redshift.service/redshift.service
[Unit]
Description=Redshift colour temperature adjuster
PartOf=graphical-session.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/a2px4kdz1jm03f8ifr1pzir0csfmyrlv-glibc-locales-2.31/lib/locale/locale-archive"
Environment="PATH=/nix/store/z1qvlavy35wanw5k54fvvfffws5bvigj-coreutils-8.31/bin:/nix/store/3fvzxz59gacagpwyzpfdiinc1yv46hw1-findutils-4>
Environment="TZDIR=/nix/store/w1g27pgslf28nh1py1szj7lk4xksdhqq-tzdata-2020c/share/zoneinfo"



ExecStart=/nix/store/f38nk3a9qq415zhar429j7fr7czarvcg-gammastep-2.0.6/bin/gammastep-indicator -c /nix/store/xswxcml4r3fdzviyqwd399lpzsia>
Restart=always
RestartSec=3


~ 12s
❯ cat /nix/store/xswxcml4r3fdzviyqwd399lpzsia3v27-redshift.conf 
[general]
temp-day=5500
temp-night=3700
fade=1
location-provider=manual
brightness-day=1.000000
brightness-night=1.000000
gamma-day=1.000000
gamma-night=0.800000



[manual]
lat=-23.500000
lon=-46.600000
```

For `redshift` case:

```nix
let
    redshiftModuleRefactor = fetchTarball {
    url = "https://github.com/thiagokokada/nixpkgs/archive/1bea263ca0937e4d7dd08b85545a2426223c7a79.tar.gz";
    sha256 = "0gawqndyj2n23mhsp93rlacrfb8x86rr6hd7d9waknh6fpqbnixr";
  };
in{
  # Backport module from unstable.
  imports = [
    "${redshiftModuleRefactor}/nixos/modules/services/x11/redshift.nix"
  ];

  disabledModules = [
    "services/x11/redshift.nix"
  ];

  location.provider = "geoclue2";

  services = {
    redshift = {
      enable = true;
      temperature = {
        day = 5500;
        night = 3700;
      };
      gamma = {
        day = 1.0;
        night = 0.8;
      };
      package = pkgs.unstable.redshift;
      executable = "/bin/redshift-gtk";
    };
  };
}
```

```sh
❯ systemctl cat --user redshift.service
# /nix/store/9xqyys1w2lb6f9wma2zjjfyhr4hsjsc7-unit-redshift.service/redshift.service
[Unit]
Description=Redshift colour temperature adjuster
PartOf=graphical-session.target

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/a2px4kdz1jm03f8ifr1pzir0csfmyrlv-glibc-locales-2.31/lib/locale/locale-archive"
Environment="PATH=/nix/store/z1qvlavy35wanw5k54fvvfffws5bvigj-coreutils-8.31/bin:/nix/store/3fvzxz59gacagpwyzpfdiinc1yv46hw1-findutils-4>
Environment="TZDIR=/nix/store/w1g27pgslf28nh1py1szj7lk4xksdhqq-tzdata-2020c/share/zoneinfo"



ExecStart=/nix/store/kx8r729wmn9nsm0plqiqv6gvkiah8jwy-redshift-1.12/bin/redshift-gtk -c /nix/store/6ffjf4pbb68ffx6xr0hy2dcjg5rkyi3x-reds>
Restart=always
RestartSec=3


~
❯ cat /nix/store/6ffjf4pbb68ffx6xr0hy2dcjg5rkyi3x-redshift.conf 
[redshift]
temp-day=5500
temp-night=3700
fade=1
location-provider=geoclue2
brightness-day=1.000000
brightness-night=1.000000
gamma-day=1.000000
gamma-night=0.800000





```
