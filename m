From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opencl regression: `OCL_ICD_VENDORS` not setup anymore?
Date: Fri, 07 Jan 2022 16:30:16 +0000
Message-ID: <153865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153865
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As discussed here, it seems that since "recently" (I noticed that regression a few months ago, and I'm pretty sure that around one or two years ago it was working) opencl's environment variable is not properly configured when using `  hardware.opengl.extraPackages = with pkgs; [ intel-ocl ];`:
```
[nix-shell:~]$ clinfo
Number of platforms                               0

[nix-shell:~]$ OCL_ICD_VENDORS=/run/opengl-driver/etc/OpenCL/vendors clinfo
Number of platforms                               1
  Platform Name                                   Intel(R) OpenCL
[...]
```

Also, I'm not sure why but my opengl GPU is not recognized while ubuntu can see it...  But guess it's a different problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Just add `  hardware.opengl.extraPackages = with pkgs; [ intel-ocl ];`
2. Check that the `OCL_ICD_VENDORS` environment variable is empty and that `clinfo` reports no opencl material.

### Expected behavior
I expect opencl to just work when properly installed.

### Notify maintainers
Sorry, I'm not sure who to notify... I just picked random people that modified the module, congrats you are the chosen ones ;-)

@jonringer @Infinisil @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153865
