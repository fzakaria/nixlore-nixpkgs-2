From: "joeriexelmans" <joeriexelmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg-server fails to start on 22.05: "no screens found"
Date: Fri, 26 Aug 2022 11:58:59 +0000
Message-ID: <177775.c1228402682@nixpkgs.nixlore.dev>
In-Reply-To: <177775@nixpkgs.nixlore.dev>
References: <177775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177775#issuecomment-1228402682
X-GitHub-Login: joeriexelmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue on 22.05 with the Linux kernel 5.15 on an Intel i7-1265U. Switching to kernel 5.19 (the latest kernel in nixpkgs 22.05 at the time of writing) solved it.
Try adding the following line to your `/etc/nixos/configuration.nix`:
```
boot.kernelPackages = pkgs.linuxPackages_5_19;
```
