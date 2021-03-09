From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire crashes - Command "modules" does not exist
Date: Tue, 09 Mar 2021 09:08:50 +0000
Message-ID: <115492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115492
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Pipewire fails to start.

**To Reproduce**
Steps to reproduce the behavior:
1. `systemctl --user status pipewire`
```
Mar 09 09:56:24 dseNix systemd[3372]: Started Multimedia Service.
Mar 09 09:56:24 dseNix pipewire[3430]: failed to parse config: /nix/store/pfrnpi2dmj6flh04bcah147wkw7fc3xf-pipewire.conf:2: Command "modules" does not exist
Mar 09 09:56:24 dseNix systemd[3372]: pipewire.service: Main process exited, code=exited, status=255/EXCEPTION
Mar 09 09:56:24 dseNix systemd[3372]: pipewire.service: Failed with result 'exit-code'.
Mar 09 09:56:24 dseNix systemd[3372]: pipewire.service: Scheduled restart job, restart counter is at 5.
Mar 09 09:56:24 dseNix systemd[3372]: Stopped Multimedia Service.
Mar 09 09:56:24 dseNix systemd[3372]: pipewire.service: Start request repeated too quickly.
Mar 09 09:56:24 dseNix systemd[3372]: pipewire.service: Failed with result 'exit-code'.
Mar 09 09:56:24 dseNix systemd[3372]: Failed to start Multimedia Service.
```
**Expected behavior**
Pipewire does not crash.

**Additional context**
```
    pipewire = { 
      enable = true;
    };  
```


**Notify maintainers**
@jansol 


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.1-zen1, NixOS, 21.05pre274338.102eb68ceec (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre274338.102eb68ceec, nixosstable-20.09.3398.f26c6ddc472"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
services.pipewire
# a list of nixos modules affected by the problem
module:
pipewire
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115492
