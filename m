From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.10.17 nvidia modules build failed
Date: Mon, 01 Mar 2021 01:47:08 +0000
Message-ID: <114075.c787579480@nixpkgs.nixlore.dev>
In-Reply-To: <114075@nixpkgs.nixlore.dev>
References: <114075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114075#issuecomment-787579480
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would be helpful if we had at least `boot.kernelModules`.

```
boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.tmpOnTmpfs = true;
  boot.extraModulePackages = [ config.boot.kernelPackages.acpi_call ];
  boot.kernelModules = ["acpi_call" "coretemp" ];
  console.earlySetup = true;
```

also, this may be relevant:
```
services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.prime.sync.enable = true;
  # Bus ID of the NVIDIA GPU. You can find it using lspci
  hardware.nvidia.prime.nvidiaBusId = "PCI:1:0:0";
  # Bus ID of the Intel GPU. You can find it using lspci
  hardware.nvidia.prime.intelBusId = "PCI:0:2:0";
```
, where the nvidia module is introduced.
