From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Thu, 29 Jul 2021 14:30:53 +0000
Message-ID: <126141.c889195414@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-889195414
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand/experiment, the proposed temporal fixe downloads everything into the live `/nix` folder instead of the `/mnt/nix/` folder:
```
nix-build '<nixpkgs/nixos>' -A config.system.build.toplevel -I nixos-config=/mnt/etc/nixos/configuration.nix
sudo nixos-install
```
The problem is that the livecd does not have a huge space, and it tends to run out of space. Is there a way to download packages in the `/mnt/nix` store to benefit from a larger space?

-- EDIT --

I also tried to upgrade nix using the unstable channel (I though the bug was not present in master) and upgrade nix with `nix-env -iA nixos.nix`, but it seems that it is not enough to allow `nixos-install` to run flawlessly.
