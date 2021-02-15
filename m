From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox-modules-6.1.16-5.10.15 is broken and linuxPackages_5_8 has disappeared
Date: Mon, 15 Feb 2021 00:06:18 +0000
Message-ID: <113166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113166
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After an update from:
https://releases.nixos.org/nixos/20.09/nixos-20.09.2718.e4adbfbab8a
to:
https://releases.nixos.org/nixos/20.09/nixos-20.09.3124.2118cf551b9
`linuxPackages_5_8` that I was using has disappeared. `virtualbox-modules` are broken for newest kernel version.

I have [this `boot.kernelPackages` pin to 5.8](https://github.com/unclechu/nixos-config/blob/0aa1966df13e5756f37da4ab47eb050ed6ac88f4/hardware/wenzel-nixos-pc.nix#L25-L30) in order to build the non-broken version. But no there is no 5.8, if I try it with `pkgs.linuxPackages_5_10` it shows that it’s broken.

```
λ sudo nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
error: Package ‘virtualbox-modules-6.1.16-5.10.15’ in /nix/store/b5agxjgc63rlji3pvkdg9ksb4j5mpa43-nixos/nixos/pkgs/os-specific/linux/virtualbox/default.nix:20 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113166
