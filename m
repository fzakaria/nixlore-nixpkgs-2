From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Fri, 14 Jul 2023 10:10:29 +0000
Message-ID: <241373.c1635630928@nixpkgs.nixlore.dev>
In-Reply-To: <241373@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#issuecomment-1635630928
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried and failed to build this on an aarch64-darwin:

```
$ time nix build github:nikstur/nixpkgs/qemu-vm-simplify-nix-store-image#darwin.builder
cannot build on 'ssh-ng://builder@localhost': error: failed to start SSH connection to 'builder@localhost'
Failed to find a machine for remote build!
derivation: 09iabcqpg3i3q0dz6d2r4paqhrg0psh7-append-initrd-secrets.drv
...
required (system, features): (aarch64-linux, [])
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
([aarch64-linux], 8, [], [])
error: a 'aarch64-linux' with features {} is required to build '/nix/store/vl9n3piy8c9vq2d2k83h3mg35x80xydr-X-Restart-Triggers.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```

These do build for me:
```
time nix build github:nixos/nixpkgs/nixos-23.05#darwin.builder
time nix build github:nixos/nixpkgs/nixos-unstable#darwin.linux-builder
```

So I suspect a problem has been introduced somewhere?
