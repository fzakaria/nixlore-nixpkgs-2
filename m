From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel Lockdown is not enabled
Date: Fri, 24 Jan 2025 15:33:21 +0000
Message-ID: <251159.c2612809862@nixpkgs.nixlore.dev>
In-Reply-To: <251159@nixpkgs.nixlore.dev>
References: <251159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251159#issuecomment-2612809862
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some movement on combining lockdown and still having a reproducible kernel upstream, https://lore.kernel.org/all/20250120-module-hashes-v2-0-ba1184e27b7f@weissschuh.net/

I'm taking it for a spin with:

```
  boot.kernelPackages = pkgs.linuxPackagesFor (
    pkgs.linuxKernel.kernels.linux_testing.overrideAttrs(a: {
      # avoid invalidating module hashes
      # TODO check if we should make this more fine-grained to
      # to avoid undesirable side effects.
      dontStrip = true;

      postPatch = a.postPatch + ''
        chmod a+x scripts/module-hashes.sh
        patchShebangs scripts/module-hashes.sh
      '';
    }));
  boot.kernelPatches = [
    {
      patch = pkgs.fetchpatch {
        name = "module-hashes-v2-1";
        url = "https://lore.kernel.org/all/20250120-module-hashes-v2-1-ba1184e27b7f@weissschuh.net/raw";
        hash = "sha256-6BcMDbaoetRwv0GlksAgp1k638nDMo0Svn7oXklFbKs=";
      };
      extraConfig = ''
        MODULE_SIG n
        MODULE_HASHES y
        MODULE_SIG_POLICY y
        SECURITY_LOCKDOWN_LSM y
      '';
    }
    {
      patch = pkgs.fetchpatch {
        name = "module-hashes-v2-2";
        url = "https://lore.kernel.org/all/20250120-module-hashes-v2-2-ba1184e27b7f@weissschuh.net/raw";
        hash = "sha256-PQ1YsK+aqTI57qMPUh/MtLS97iU17MyjGLI2W4p3Y8I=";
      };
    }
      patch = pkgs.fetchpatch {
        name = "module-hashes-v2-3";
        url = "https://lore.kernel.org/all/20250120-module-hashes-v2-3-ba1184e27b7f@weissschuh.net/raw";
        hash = "sha256-qwcOU68tY9td9IllaP2kjeTz/xgGZSgSnyp2gOxxxGk=";
      };
    }
    {
      patch = pkgs.fetchpatch {
        name = "module-hashes-v2-4";
        url = "https://lore.kernel.org/all/20250120-module-hashes-v2-4-ba1184e27b7f@weissschuh.net/raw";
        hash = "sha256-RAwao/bRAA7tPKHS6DXKODdy9DHDvi0q/VRMr+8aD1E=";
      };
    }
    {
      patch = pkgs.fetchpatch {
        name = "module-hashes-v2-5";
        url = "https://lore.kernel.org/all/20250120-module-hashes-v2-5-ba1184e27b7f@weissschuh.net/raw";
        hash = "sha256-HlGkral6snZnxaNvjWR6S91Fh1jKdMj500LBNASmunc=";
      };
    }
    {
      patch = pkgs.fetchpatch {
        name = "module-hashes-v2-6";
        url = "https://lore.kernel.org/all/20250120-module-hashes-v2-6-ba1184e27b7f@weissschuh.net/raw";
        hash = "sha256-uzsBaC5CAa/hCi5o2ziRCaelmwvng1pRJEcPqQBQ/sc=";
      };
    }
  ];
```

This seems to work at first glance: indeed loading modules from my system kernel works, but loading a completely different on gives the slightly-confusing `modprobe: ERROR: could not insert 'btusb': Required key not available` (I checked, indeed it returns this error when the hash is not found ;) )

(this is with nixos-unstable at 5df43628fdf0. of course this will need additional work if we want to support loading out-of-tree modules, but it's already a nice start)
