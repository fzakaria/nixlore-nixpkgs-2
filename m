From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ethminer/amdgpu ring sdma0 timeout
Date: Fri, 29 Jan 2021 18:48:25 +0000
Message-ID: <111189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111189
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using ethminer, I am consistently able to trigger an amdgpu ring sdma0 timeout error when switching workspaces in i3.  Note that I am not using ethminer in nixpkgs, I am using a custom build to circumvent downloading CUDA files because I'm using AMD and I don't need it.  After swapping workspaces during mining, it causes i3 to remain unresponsive until I quit my X11 session (see log below).  I suspect this is an issue with nixpkgs's amdgpu, OpenCL, or ROCm packages and not ethminer.  I get 0 hashes/second from ethminer regardless of if I swap workspaces or not.

**To Reproduce**
Steps to reproduce the behavior:
1. clone ethminer `git clone https://github.com/ethereum-mining/ethminer.git --recursive && cd ethminer`
2. enter nix-shell `NIXPKGS_ALLOW_UNFREE=1 nix-shell` ([shell.zip](https://github.com/NixOS/nixpkgs/files/5895553/shell.zip))
3. edit `libpoolprotocols/CMakeLists.txt`, on line 14 change `jsoncpp_lib_static` to `jsoncpp_lib`
4. configure and build with cmake `mkdir build && cd build && cmake --configure .. -DHUNTER_ENABLED=OFF -DETHASHCL=ON -DETHASHCUDA=OFF -DETHDBUS=OFF -DBINKERN=OFF -DAPICORE=OFF -DCMAKE_BUILD_TYPE=Release -GNinja && cmake --build . -j 12`
5. run ethminer in test mode `ethminer/ethminer -Z 1`
6. swap workspaces in i3 with $mod+num

**Additional context**
relevant portion of dmesg log:
```
[  426.867276] [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring sdma0 timeout, signaled seq=2879, emitted seq=2881
[  426.867307] [drm:amdgpu_job_timedout [amdgpu]] *ERROR* Process information: process  pid 0 thread  pid 0
[  426.867310] amdgpu 0000:08:00.0: amdgpu: GPU reset begin!
[  426.867328] Evicting PASID 0x800a queues
[  426.867524] amdgpu 0000:08:00.0: amdgpu: Guilty job already signaled, skipping HW reset
[  426.867532] amdgpu 0000:08:00.0: amdgpu: GPU reset(1) succeeded!
```

you can view the entire log here
[log.txt](https://github.com/NixOS/nixpkgs/files/5895569/log.txt)

here is my clinfo output
[clinfo.txt](https://github.com/NixOS/nixpkgs/files/5895652/clinfo.txt)


**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.16, NixOS, 20.09.2750.85abeab48b5 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(james): `""`
 - channels(root): `"nixos-20.09.2750.85abeab48b5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111189
