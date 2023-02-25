From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Obsidian update failed with nixpkgs-unstable on darwin
Date: Sat, 25 Feb 2023 11:14:19 +0000
Message-ID: <218218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218218
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```console
trying https://github.com/obsidianmd/obsidian-releases/releases/download/v1.1.15/Obsidian-1.1.15-universal.dmg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 57.3M  100 57.3M    0     0  1392k      0  0:00:42  0:00:42 --:--:-- 1766k
100  154M  100  154M    0     0  1558k      0  0:01:41  0:01:41 --:--:-- 2008k
error: hash mismatch in fixed-output derivation '/nix/store/71f5vz2fcjmrjv1pswxrnqfnfi3069z8-Obsidian-1.1.15-universal.dmg.drv':
         specified: sha256-x+9WG938YQFP/HF7B9xENOXFSdOrPFOJ1ufxXj3kXps=
            got:    sha256-8cHNIpgRhEQRRcuM0t6zZNweb92nMe8GopgjYfOLRSA=
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `darwin-rebuild switch`

### Additional context
After the automatic update https://github.com/NixOS/nixpkgs/pull/217719, the hash was changed only for non-darwin and remains the same for darwin.

### Notify maintainers
Hi @qbit, maybe you can take care of it as an original reviewer? Thanks in advance.

### Metadata
```console
~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.3.0, macOS 13.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(vitaliy.lagutin): `"darwin, home-manager-22.11.tar.gz, nixpkgs-unstable"`
 - channels(root): `"nixpkgs-22.11-darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218218
