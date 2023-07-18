From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Tue, 18 Jul 2023 14:36:53 +0000
Message-ID: <244159.c1640353626@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1640353626
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Quickfix

1. Add this to `/etc/nixos/configuration.nix` to [pin nixpkgs](https://nix.dev/reference/pinning-nixpkgs) to just before the [offending commit](https://github.com/NixOS/nixpkgs/commit/e5a213cdcef7cebd8c2e2e07767fc943370dfbb5):
```nix
  nix.nixPath = [
    "nixpkgs=https://github.com/NixOS/nixpkgs/archive/b6bbc53029a31f788ffed9ea2d459f0bb0f0fbfc.tar.gz"
    "nixos-config=/etc/nixos/configuration.nix"
    "/nix/var/nix/profiles/per-user/root/channels"
  ];
```
2. Run `sudo nixos-rebuild switch` once. It updates the `NIX_PATH` for future invocations.
3. Run `sudo nixos-rebuild switch` a second time. It rebuilds your system taking into account the new `NIX_PATH`.

Just hope that downgrading all the other software updated since then won't break anything else :crossed_fingers: (It didn't on my server)
