From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GCE image Segmentation fault during build for 21.05
Date: Sun, 06 Jun 2021 17:35:28 +0000
Message-ID: <125982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125982
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Try to build new 21.05 image for nixos for google cloud by running create-gce.sh
from /home/mudrii/src/nixpkgs/nixos/maintainers/scripts/gce from branch release-21.05

Gs Buket is created and accessible

**To Reproduce**
Steps to reproduce the behavior:
1.  in nixpkgs repo `git switch release-21.05`
2. run ` /home/mudrii/src/nixpkgs/nixos/maintainers/scripts/gce/create-gce.sh`

**Expected behavior**
Error
```
[mudrii@p53-nixos:~/src/nixpkgs/nixos/maintainers/scripts/gce] (release-21.05)$ ./create-gce.sh 
these 3 paths will be fetched (53.98 MiB download, 344.43 MiB unpacked):
  /nix/store/2jwj2kl01n465l21hq2kdz9fsyxa40kn-python3.8-crcmod-1.7
  /nix/store/axvk0d9ggjv0qi744yf4i8yw3ww0fxqk-python3-3.8.9-env
  /nix/store/z1iavaplj8sgfn1vrgc7534r6pcs1mzz-google-cloud-sdk-340.0.0
copying path '/nix/store/2jwj2kl01n465l21hq2kdz9fsyxa40kn-python3.8-crcmod-1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/axvk0d9ggjv0qi744yf4i8yw3ww0fxqk-python3-3.8.9-env' from 'https://cache.nixos.org'...
copying path '/nix/store/z1iavaplj8sgfn1vrgc7534r6pcs1mzz-google-cloud-sdk-340.0.0' from 'https://cache.nixos.org'...
./create-gce.sh: line 15: 412008 Segmentation fault      (core dumped) nix-build '<nixpkgs/nixos/lib/eval-config.nix>' -A config.system.build.googleComputeImage --arg modules "[ <nixpkgs/nixos/modules/virtualisation/google-compute-image.nix> ]" --argstr system x86_64-linux -o gce -j 10
```
#### Speculation

seems the issue is related to the flag passed in the script for nix-build -j 10
I can't find any reference for this flag in man.

By removing the flag `-j 10`  no errors is reporting but the image is not built.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.4, NixOS, 21.05.804.5de44c15758 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"home-manager-21.05, nixos-21.05.804.5de44c15758, unstable-21.11pre293730.1ca6b0a0cc3"`
 - channels(mudrii): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125982
