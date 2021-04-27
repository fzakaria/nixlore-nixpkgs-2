From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install: support installing a minimal base, then nixos-enter and complete the full install
Date: Tue, 27 Apr 2021 20:14:12 +0000
Message-ID: <114182.c827899559@nixpkgs.nixlore.dev>
In-Reply-To: <114182@nixpkgs.nixlore.dev>
References: <114182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114182#issuecomment-827899559
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think `nixos-install` already support this, and beyond that, even passes through nix `--option`, *and* supports installing flake references.

Note how it builds into `--store "$mountPoint"`: https://github.com/NixOS/nixpkgs/blob/093c7395732496848b7c89eb0210151a8744ed92/nixos/modules/installer/tools/nixos-install.sh#L155-L157

(In my defense, it looks like I was manually running `nix-store -r` in the install media so that I could use my caches, but this is unnecessary, thanks to the foresight and wisdom of past `nixos-install` authors.)

I'll have a new laptop soon that I'm hoping to test this with (system closure pre-cached in cachix, single large nixos-install command to install it from flakes+ my caches). Something like this:

```
nixos-install \
  --root /mnt \
  --flake github:colemickens/nixcfg#ryzia \
  --option 'extra-binary-caches' 'https://cache.nixos.org https://colemickens.cachix.org https://nixpkgs-wayland.cachix.org' \
  --option 'trusted-public-keys' 'cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= colemickens.cachix.org-1:bNrJ6FfMREB4bd4BOjEN85Niu8VcPdQe4F4KxVsb/I4= nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA='      
```
