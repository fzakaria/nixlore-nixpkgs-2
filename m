From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation Issue: How to rebuild a kernel with a custom kernel config
Date: Wed, 22 Jun 2022 08:52:48 +0000
Message-ID: <178476.c1162831818@nixpkgs.nixlore.dev>
In-Reply-To: <178476@nixpkgs.nixlore.dev>
References: <178476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178476#issuecomment-1162831818
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the error is because you are trying to use *just* a kernel for kernelPackages, while that includes other things as well (e.g. an nvidia driver).

See e.g. `linuxPackages_custom_tinyconfig_kernel` in all-packages.nix for an example. Or the option description of boot.kernelPackages.
```nix
    base = linuxPackages.kernel;
    tinyLinuxPackages = linuxKernel.customPackage {
      inherit (base) version src;
      allowImportFromDerivation = false;
      configfile = linuxConfig {
        makeTarget = "tinyconfig";
        src = base.src;
      };
    };


```
