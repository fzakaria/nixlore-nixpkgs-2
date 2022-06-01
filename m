From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-modules: inconsistent kernel versions: 5.15.z for 5.18.z
Date: Wed, 01 Jun 2022 22:55:47 +0000
Message-ID: <175776.c1144222765@nixpkgs.nixlore.dev>
In-Reply-To: <175776@nixpkgs.nixlore.dev>
References: <175776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175776#issuecomment-1144222765
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the below `linuxPackages.kernel` uses 5.15 even if user has `boot.kernelPackages = pkgs.linuxPackages_latest;` in `configuration.nix`:
```
  new-lg4ff = callPackage ../os-specific/linux/new-lg4ff {
    inherit (linuxPackages) kernel;
  };
```

Also I think `extraModulePackages / kernelModules` should use `enable` option below. AFAIU it's defined, but not used: module always gets included into user's config:


```
  options.hardware.new-lg4ff = {
    enable = mkOption {
      type = types.bool;
      default = false;
      description = ''
        Enables improved Linux module drivers for Logitech driving wheels.
        This will replace the existing in-kernel hid-logitech modules.
        Works most notably on the Logitech G25, G27, G29 and Driving Force (GT).
      '';
    };
  };

  config = {
    boot = {
      extraModulePackages = [ pkgs.new-lg4ff ];
      kernelModules = [ "hid-logitech-new" ];
    };
  };
```
