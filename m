From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: udev-worker nvidia process failing on unstable
Date: Wed, 26 Jun 2024 17:17:34 +0000
Message-ID: <232286.c2192246465@nixpkgs.nixlore.dev>
In-Reply-To: <232286@nixpkgs.nixlore.dev>
References: <232286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232286#issuecomment-2192246465
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it'll auto-block but it should be turned off by default as far as I can tell, try running nvtop and see if it detects both GPU's or just the Nvidia one.

![image](https://github.com/NixOS/nixpkgs/assets/17461028/699ab6b5-b16b-4e84-868e-504a981b17d9)

What helped a lot as well, in my case, was using [nixos-hardware](https://github.com/nixos/nixos-hardware) for all the hardware niche stuff. [For example check out the following.](https://github.com/bddvlpr/resonance/blob/ac6058081b6f57562de970c28b51db893ec836fc/systems/dissension/hardware.nix#L2-L5)
```nix
  imports = with inputs.hardware.nixosModules; [
    common-pc-ssd
    common-cpu-amd
    common-gpu-nvidia-nonprime
  ];
  ```
