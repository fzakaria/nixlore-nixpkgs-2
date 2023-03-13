From: "stffffn" <stffffn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 22.11 does not support AMD Raphael 7000 series integrated graphics
Date: Mon, 13 Mar 2023 20:20:15 +0000
Message-ID: <209327.c1466901489@nixpkgs.nixlore.dev>
In-Reply-To: <209327@nixpkgs.nixlore.dev>
References: <209327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209327#issuecomment-1466901489
X-GitHub-Login: stffffn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have encountered the same issue using the IGPU of my 7950x.  
Did you add/change anything else besides switching to the latest kernel?

With the latest kernel I'm able to boot into the display manager (LightDM), but I still have issues with desktop environments. They are either completely white and I can only see the cursor (KDE Plasma and GNOME) or I have a white flashing screen (XFCE).

---

**EDIT:**
I found the solution for my problem.  
You also have to add a kernel parameter to `configuration.nix` besides the latest kernel:
```
boot.kernelPackages = pkgs.linuxPackages_latest;
boot.kernelParams = ["amdgpu.sg_display=0"];
```

I have written a short blog post about it:  
[NixOS + AMD Raphael iGPU: Fix for white/flashing screens and a guide for graphical installation](https://blabli.blog/post/2023/03/14/nixos-amd-raphael-igpu-screen-issues/)
