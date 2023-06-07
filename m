From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken "kernel.features" in linuxManualConfig
Date: Wed, 07 Jun 2023 12:32:42 +0000
Message-ID: <216529.c1580722496@nixpkgs.nixlore.dev>
In-Reply-To: <216529@nixpkgs.nixlore.dev>
References: <216529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216529#issuecomment-1580722496
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the `features` passed to `manualConfig` is ignored and useless.
In nixpkgs, features are set [here](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/kernel/generic.nix#L204) and applied to the kernel at L228.

If everything works fine, we can manually override it, like this:
``` nix
  let
    kernel = manualConfig(...);
    passthru = {
      features = {...};
    };
    finalkernel = lib.extendDerivation true passthru kernel;
```
and use the `finalkernel`.

However, this also doesn't work currently, due to #111504 and https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/kernel.nix#L43 ...

So, finally, we should write something like this:

```nix
  let
    kernel = manualConfig(...);
    passthru = {
      features = {...};
    };
    finalkernel = kernel.overrideAttrs(old: {passthru = old.passthru // passthru;});
```

and I hope this can work ...

Update: It seems working very well on my machine!

My dear steam, long time no see!

And it would be great if my experience can help you guys!
