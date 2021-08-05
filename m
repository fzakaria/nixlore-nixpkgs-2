From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Thu, 05 Aug 2021 04:14:37 +0000
Message-ID: <132206.c893150458@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-893150458
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's helpful but I had this packaged privately a while ago and working for my clevo-based laptop:

- module: https://github.com/Vodurden/devbox/blob/f06f565286e069ec5c58c222c97e37f0f7c5b551/nix/modules/nixos/tuxedo-control-center.nix
- `tuxedo-cc-wmi`: https://github.com/Vodurden/devbox/blob/f06f565286e069ec5c58c222c97e37f0f7c5b551/nix/pkgs/tuxedo-cc-wmi/default.nix
- `tuxedo-control-center`: https://github.com/Vodurden/devbox/blob/f06f565286e069ec5c58c222c97e37f0f7c5b551/nix/pkgs/tuxedo-control-center/default.nix

Using the module looked like this:

```
  services.tuxedo-control-center = {
    enable = true;
    acProfile = "NixOS";
    batteryProfile = "NixOS";
    profiles."NixOS" = {
      cpuGovernor = "powersave";
      cpuEnergyPerformancePreference = "balance_performance";
      fanProfile = "Silent";
    };
  };
```

I'm not willing to submit it upstream since I no longer use the module and I _think_ tuxedo control center has been re-organised since I wrote the package, but I figure this might help someone in building a new derivation \:)
