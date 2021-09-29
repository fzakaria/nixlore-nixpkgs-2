From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Qemu restoration
Date: Wed, 29 Sep 2021 12:14:18 +0000
Message-ID: <127933.c930119297@nixpkgs.nixlore.dev>
In-Reply-To: <127933@nixpkgs.nixlore.dev>
References: <127933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933#issuecomment-930119297
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you break unstable-small again?

From our Hydra (don't mind the weird name of nixpkgs):
```
in job ‘nixos.tests.boot.biosCdrom’:
error: getting status of '/nix/store/nd3fl6bqmw44adz0grd18v6i9jq21zr6-nixpkgs-patched/nixos/lib/qemu-flags.nix': No such file or directory
```

Probably because of this file:
```
nixos/tests/boot.nix:with import ../lib/qemu-flags.nix { inherit pkgs; };
```
