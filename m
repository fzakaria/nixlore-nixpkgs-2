From: "davidwilemski" <davidwilemski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atop: atopgpud fails to start when programs.atop.atopgpu.enable is true
Date: Sat, 07 Jan 2023 04:41:47 +0000
Message-ID: <209416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209416
X-GitHub-Login: davidwilemski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`atop` provides the ability to monitor (Nvidia) GPU utilization as optional functionality. When `programs.atop.atopgpu.enable` is set, a systemd service is enabled to start `atopgpud` which is required to enable this ability. `atopgpud` appears to be a Python program that `atop` communicates with in order to monitor the GPU.

When checking the status of the systemd service after enabling atopgpu in my config, I saw:

```console
$ systemctl status atopgpu.service
● atopgpu.service - Atop GPU stats daemon
     Loaded: loaded (/etc/systemd/system/atopgpu.service; linked; preset: enabled)
     Active: active (exited) since Fri 2023-01-06 21:52:42 CST; 13s ago
       Docs: man:atopgpud(8)
    Process: 771782 ExecStart=/nix/store/arn1wq05k8is8j99kfflp20vvhwbvb2b-atop-2.7.1/bin/atopgpud (code=exited, status=0/SUCCESS)
   Main PID: 771782 (code=exited, status=0/SUCCESS)
         IP: 0B in, 0B out
        CPU: 42ms

Jan 06 21:52:42 faolin systemd[1]: Starting Atop GPU stats daemon...
Jan 06 21:52:42 faolin .atopgpud-wrapp[771782]: atopgpud ERROR: Shared lib 'libnvidia-ml' probably not installed!
Jan 06 21:52:42 faolin systemd[1]: Finished Atop GPU stats daemon.

```

### Steps To Reproduce
Steps to reproduce the behavior:
1. set `programs.atop.atopgpu.enable = true` in config
2. Run `systemctl status atopgpu.service` and see the process failed.
3. Run `atop`, press 'e' to enter the GPU view. See error message about missing `atopgpud`.

### Expected behavior

`systemctl status atopgpu.service` should show that `atopgpud` was started successfully.

When inside of `atop`, when I press 'e' it should load its GPU utilization view.

### Screenshots

Result when pressing 'e' inside of `atop`:
![image](https://user-images.githubusercontent.com/403152/211130925-f593f4db-cf5c-489f-922b-9dc750ed03b0.png)

### Additional context
I've done some initial debugging and will comment with my findings below.

### Notify maintainers
@7c6f434c 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.82, NixOS, 22.11 (Raccoon), 22.11.1169.619a61fcfde`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(dtw): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209416
