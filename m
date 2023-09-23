From: "dwarf-king-hreidmar" <dwarf-king-hreidmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulseaudio package missing config directory
Date: Sat, 23 Sep 2023 20:40:06 +0000
Message-ID: <256965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256965
X-GitHub-Login: dwarf-king-hreidmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When pulseaudio starts up it emits the following error: 
```
Sep 23 19:35:13 muhost pulseaudio[1905]: stat('/etc/pulse/default.pa.d'): No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the pulseaudio package
2. Restart host
3. Check journal

### Expected behavior
I expect the required folder to exist after installing the pulseaudio package in NixOS


### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.54, NixOS, 23.05 (Stoat), 23.05.3686.55ac2a9d2024`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - channels(dkh): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Extra
I was able to remove this error by creating the following nixos config: 
```
  systemd.tmpfiles.rules =
  [
    "d /etc/pulse/default.pa.d 0444 root root"
  ] ;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256965
