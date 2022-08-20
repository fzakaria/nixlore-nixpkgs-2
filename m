From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Sat, 20 Aug 2022 21:42:33 +0000
Message-ID: <122993.c1221414184@nixpkgs.nixlore.dev>
In-Reply-To: <122993@nixpkgs.nixlore.dev>
References: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993#issuecomment-1221414184
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are all my workarounds for getting basic GPIOs working on the Raspberry Pi 3B+ with NixOS 22.05 and python.

I am using poetry to manage my code, I made a couple hacks to patch in a `/proc/cpuinfo` from raspbian.  This kills auto-detect, but for a personal project it works great.

```nix
let
  proc_cpuinfo = ./proc_cpuinfo.txt;
in
poetry2nix.mkPoetryApplication {
  projectDir = ./.;
  # Hacks to fix: https://github.com/NixOS/nixpkgs/issues/122993
  overrides = pkgs.poetry2nix.overrides.withDefaults (self: super: {
    rpi-gpio = super.rpi-gpio.overridePythonAttrs (old: {
      postPatch = ''
        substituteInPlace source/cpuinfo.c \
          --replace "/proc/cpuinfo" "${proc_cpuinfo}"
      '';
    });
    gpiozero = super.gpiozero.overridePythonAttrs (old: {
      postPatch = ''
        substituteInPlace gpiozero/pins/local.py \
          --replace "/proc/cpuinfo" "${proc_cpuinfo}"
      '';
    });
  });
};
```

Then I got errors because `/dev/gpiomem` did not exist.

I needed to set `boot.kernelPackages` to `pkgs.linuxKernel.packages.linux_rpi3`.

Then it stopped building because of another issue, #154163.

I did the workaround for #154163, an overlay to ignore the problem:

```nix
nixpkgs.overlays = [
  (final: super: {
    makeModulesClosure = x:
      super.makeModulesClosure (x // { allowMissing = true; });
  })
];
```

Then I had kernel panic at boot because of `brcmfmac`, some closed source binary blob 💩.

Disabling nasty closed source blobs with `hardware.enableRedistributableFirmware = false;` made it boot.

4 hacks/patches later GPIOs work :tada:
