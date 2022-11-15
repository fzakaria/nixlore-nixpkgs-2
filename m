From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvtop: error while loading shared libraries: libsystemd.so.0: cannot open shared object file: No such file or directory
Date: Tue, 15 Nov 2022 16:31:23 +0000
Message-ID: <201340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201340
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running `nvtop`, I get
```
nvtop: error while loading shared libraries: libsystemd.so.0: cannot open shared object file: No such file or directory
```

Restarting the system did not help.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `export NIXPKGS_ALLOW_UNFREE=1`
2. `nix-shell -p nvtop --command nvtop`

### Expected behavior
The program should launch without crashing.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
[gaetan@cuda:~]$ nvidia-smi 
Tue Nov 15 17:29:30 2022       
+-----------------------------------------------------------------------------+
| NVIDIA-SMI 520.56.06    Driver Version: 520.56.06    CUDA Version: 11.8     |
|-------------------------------+----------------------+----------------------+
| GPU  Name        Persistence-M| Bus-Id        Disp.A | Volatile Uncorr. ECC |
| Fan  Temp  Perf  Pwr:Usage/Cap|         Memory-Usage | GPU-Util  Compute M. |
|                               |                      |               MIG M. |
|===============================+======================+======================|
|   0  NVIDIA GeForce ...  Off  | 00000000:06:00.0 Off |                  N/A |
|  0%   35C    P8    13W / 170W |     14MiB / 12288MiB |      0%      Default |
|                               |                      |                  N/A |
+-------------------------------+----------------------+----------------------+
                                                                               
+-----------------------------------------------------------------------------+
| Processes:                                                                  |
|  GPU   GI   CI        PID   Type   Process name                  GPU Memory |
|        ID   ID                                                   Usage      |
|=============================================================================|
|    0   N/A  N/A      1156      G   ...xorg-server-1.20.14/bin/X        9MiB |
|    0   N/A  N/A      1183      G   ...hell-43.1/bin/gnome-shell        3MiB |
+-----------------------------------------------------------------------------+
```

### Notify maintainers
@WilliButz @gbtb @anthonyroussel 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.78, NixOS, 22.11 (Raccoon), 22.11.20221114.013fcdd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201340
