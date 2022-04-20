From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X11 fails to start with AMD card (on NixOS 21.11)
Date: Wed, 20 Apr 2022 13:53:30 +0000
Message-ID: <169443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169443
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
...
[     5.668] (II) AMDGPU: Driver for AMD Radeon:
	All GPUs supported by the amdgpu kernel driver
[     5.671] (II) AMDGPU(0): [KMS] Kernel modesetting enabled.
[     5.671] (EE) AMDGPU(0): [drm] Failed to open DRM device for pci:0000:03:00.0: No such file or directory
[     5.671] (EE) Screen 0 deleted because of no matching config section.
[     5.671] (II) UnloadModule: "amdgpu"
[     5.671] (EE) Device(s) detected, but none match those in the config file.
[     5.671] (EE) 
Fatal server error:
[     5.671] (EE) no screens found(EE) 
```

X.0.log: https://gist.github.com/davidak/6704cc4a980745f54e614ee30520dc0a

Even without `services.xserver.videoDrivers = [ "amdgpu" ];`: https://gist.github.com/davidak/23d128e318e80bef32112baaef21d466

### Steps To Reproduce
Steps to reproduce the behavior:
1. i have rolled back from unstable where it works (not sure if X has state that might cause such issues)
2. have system with amd gpu
3. use pantheon desktop (which uses X11)

### Expected behavior
X11 starting

### Additional context
Same error message as in https://github.com/NixOS/nixpkgs/issues/167909 (same system)

It worked before on NixOS stable before i updated to unstable! I don't have the generation anymore.

### Notify maintainers

maybe @corngood ?

### Metadata

NixOS 21.11.337107.147b03fa8eb

Also reproducible with

- 21.11pre335443.e84444b14cc
- 21.11pre337040.a62ce97f92b

(pretty sure it worked there before i upgraded).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169443
