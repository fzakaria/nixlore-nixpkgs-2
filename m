From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 515.65.01 -> 515.76
Date: Sat, 22 Oct 2022 19:48:12 +0000
Message-ID: <195843.c1287895741@nixpkgs.nixlore.dev>
In-Reply-To: <195843@nixpkgs.nixlore.dev>
References: <195843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195843#issuecomment-1287895741
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ThoFrank as a heads up, backports for version upgrades just to support `linuxPackages_latest` typically do not get accepted from what I have seen.

Example: #120655

I guess since it's a minor version update, might have a better chance with this one.

I think a general thing for developers who need to work with the latest kernel is to make use of the unstable channel to pull the latest Nvidia drivers.
```sh
# nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable
```
```nix
let
  unstable = import <nixos-unstable> {
    config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
      "nvidia-x11"
      "nvidia-settings"
    ];
  };
in
{
  ...
  # Specify kernel package used.
  boot.kernelPackages = unstable.linuxPackages_latest; # Latest kernel
}
```
Just a personal tip.
