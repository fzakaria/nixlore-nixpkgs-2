From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ena: 2.7.1 -> 2.8.0
Date: Wed, 05 Oct 2022 07:16:21 +0000
Message-ID: <194411.c1268044229@nixpkgs.nixlore.dev>
In-Reply-To: <194411@nixpkgs.nixlore.dev>
References: <194411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194411#issuecomment-1268044229
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release notes also mention that the ENA drivers requires the "ptp" module. In my own testing, a AWS EC2 instance with enhanced networking will lose network connectivity in stage 1 if the ENA driver is >=2.8 but the ptp module is not present in the initrd.

In my branch I've changed the assert to check if the ptp module is not added to the boot.initrd.kernelModules and then also added it to that setting in the amazon-image.nix module.

```
# ptpInitrd = builtins.elem "ptp" config.boot.initrd.kernelModules;

assertion = versionAtLeast config.boot.kernelPackages.ena.version "2.8" -> ptpInitrd;

boot.initrd.kernelModules = [ "ptp" "xen-blkfront" "xen-netfront" ];
```

Unfortunately I didn't have time to test it more thoroughly before creating a PR so I'll just mention it here.
