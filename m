From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build nrfutil on x86_64-darwin
Date: Thu, 04 Jun 2020 10:20:59 +0000
Message-ID: <89466.c638760555@nixpkgs.nixlore.dev>
In-Reply-To: <89466@nixpkgs.nixlore.dev>
References: <89466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89466#issuecomment-638760555
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fail to understand where that dependency comes from.

If you walk along the eval stack trace, it tells you that `nrfutil` depends on `pc-ble-driver-py`, which has these build dependencies:
```nix
buildInputs = [ boost udev ];
```

`udev` in `all-packages.nix` is defined as an alias for `systemd`, hence it fails to evaluate on Darwin.
```nix
  systemd = callPackage ../os-specific/linux/systemd {
    utillinux = utillinuxMinimal; # break the cyclic dependency
  };
  udev = systemd; # TODO: move to aliases.nix
```
