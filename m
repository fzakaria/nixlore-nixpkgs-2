From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Wed, 12 Mar 2025 16:55:03 +0000
Message-ID: <132206.c2718526460@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-2718526460
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try new version now.
Added `which` command in `tccd` wrapper, added overlay in module, downgraded nixpkgs version to 22.11.
I also add this
```nix
      (lib.mkIf (lib.elem "nvidia" config.services.xserver.videoDrivers) {
        systemd.services."tccd".path = [ config.hardware.nvidia.package ];
      })
```
to allow `tccd` daemon access to `nvidia-x11` binaries (I hope this will fix `nvidia-smi` issue).
