From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.powerManagement.enable causing system suspend not to work
Date: Sat, 29 Jun 2024 08:12:49 +0000
Message-ID: <254614.c2198042899@nixpkgs.nixlore.dev>
In-Reply-To: <254614@nixpkgs.nixlore.dev>
References: <254614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254614#issuecomment-2198042899
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LDprg 
> I made a new discovery! The problem only occurs when using the open kernel module for NVIDIA, which make kind of sense.

Unfortuantely on my GeForce 1080, I have `nix eval .#nixosConfigurations.machinename.config.hardware.nvidia.open` set to false;

With `hardware.nvidia.powerManagement.enable = true`:
* On wayland I get machine lockups from suspend
* (Xorg untested)

With `hardware.nvidia.powerManagement.enable = false`:
* With wayland I get significant, persistent graphical corruption on resume
* Xorg seems to work; suspend/resume works and no graphical corruption.
