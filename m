From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: singularity cannot use nvidia gpu.
Date: Tue, 09 May 2023 10:19:30 +0000
Message-ID: <230851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230851
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
singularity cannot use nvidia gpu because it does not access 'nvidia-container-cli'

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `programs.singularity.enable=true`
2. run `singularity exec --nvccli docker://nvidia/cuda:10.0-base nvidia-smi`

### Expected behavior
return result of `nvidia-smi`

### Screenshots
![image](https://user-images.githubusercontent.com/24451978/237062676-05a0a329-0303-412d-9339-49fc257de77e.png)

### Additional context
This is because the path is not listed in singularity.conf, as also in a.
It is caused by neither the option `--nv` nor `--nvccli`.
I tried to handle it with override, but since it was called in `callPackage`, I think it is impossible to handle.
Also, I created a conf file in `/usr/local/etc/singularity/` as shown in the singularity docs, but it was not read.

### Notify maintainers
@jbedo  @ShamrockLee

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0, NixOS, 23.05 (Stoat), 23.05.20230430.da45bf6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230851
