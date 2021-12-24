From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ethminer-free no longer works with rocm
Date: Fri, 24 Dec 2021 13:52:23 +0000
Message-ID: <151994.c1000846537@nixpkgs.nixlore.dev>
In-Reply-To: <151994@nixpkgs.nixlore.dev>
References: <151994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151994#issuecomment-1000846537
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried on another machine with an older GPU (RX 480) and there it fails after the update:
```bash
# Before the update
$ nix run nixpkgs#ethminer-free -- --list-devices


ethminer 0.19.0
Build: linux/release/gnu

 Id Pci Id    Type Name                          CL    Total Memory  Cl Max Alloc  Cl Max W.Grp
--- --------- ---- ----------------------------- ----  ------------  ------------  ------------
  0 03:00.0   Gpu  gfx803                        Yes        8.00 GB       8.00 GB      256.00 B


# After the update
$ nix run nixpkgs#ethminer-free -- --list-devices


ethminer 0.19.0
Build: linux/release/gnu

Error: No usable mining devices found
```

Looks like Polaris (gfx8) support was ~~dropped~~ borked in ROCm 4.5: https://www.reddit.com/r/hardware/comments/qr5q6z/rocm_45_drops_support_for_amd_polaris_gpus/
**Edit**: Apparently a bug, so it may be enabled again in a further update? https://github.com/RadeonOpenCompute/ROCm/issues/1608
