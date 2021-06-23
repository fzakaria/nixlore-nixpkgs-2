From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: #127693
Date: Wed, 23 Jun 2021 22:37:42 +0000
Message-ID: <127711.c867204803@nixpkgs.nixlore.dev>
In-Reply-To: <127711@nixpkgs.nixlore.dev>
References: <127711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127711#issuecomment-867204803
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this breaks `nvidia_x11_legacy390` since they share `builder.sh`
```
bara@hal ~/src/nixpkgs (git)-[pr-127711] % nix-build -A linuxPackages_4_14.nvidia_x11_legacy390 

...

  LD [M]  /build/kernel/nvidia.ko
make[2]: Leaving directory '/nix/store/chq72rfvi2kx5ajv8phpmlg5m7n9gyjp-linux-4.14.237-dev/lib/modules/4.14.237/build'
make[1]: Leaving directory '/nix/store/chq72rfvi2kx5ajv8phpmlg5m7n9gyjp-linux-4.14.237-dev/lib/modules/4.14.237/source'
installing
Failed to find necessary files for power management for systemd (nvidia-sleep.sh, nvidia)
error: builder for '/nix/store/c19d0yav4fy8ql489z6762d4xi3vnima-nvidia-x11-390.143-4.14.237.drv' failed to produce output path for output 'bin' at '/nix/store/c19d0yav4fy8ql489z6762d4xi3vnima-nvidia-x11-390.143-4.14.237.drv.chroot/nix/store/r4fhfnx9snc8xvbpvavcx1p8h39967v7-nvidia-x11-390.143-4.14.237-bin'
```

The differences to legacy 3xx versions accumulate. Maybe it is time to make them two separate scripts?
