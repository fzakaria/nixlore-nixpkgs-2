From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ethminer-free no longer works with rocm
Date: Fri, 24 Dec 2021 12:56:46 +0000
Message-ID: <151994.c1000829181@nixpkgs.nixlore.dev>
In-Reply-To: <151994@nixpkgs.nixlore.dev>
References: <151994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151994#issuecomment-1000829181
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I’m not sure what the output should look like, but it seems to work fine for me (using the unstable channel, which should include the rocm update now).

```nix
# configuration.nix
hardware.opengl.extraPackages = with pkgs; [
  rocm-opencl-icd
  rocm-opencl-runtime
];
```

```bash
$ nix-shell -p ethminer-free --command 'ethminer --list-devices'


ethminer 0.19.0
Build: linux/release/gnu

 Id Pci Id    Type Name                          CL    Total Memory  Cl Max Alloc  Cl Max W.Grp
--- --------- ---- ----------------------------- ----  ------------  ------------  ------------
  0 0e:00.0   Gpu  gfx1010:xnack-                Yes        7.98 GB       7.98 GB      256.00 B
```
