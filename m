From: "kosmonavtika" <kosmonavtika@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: First letter of host key filename dropped in initrd-ssh when using path instead of string
Date: Mon, 10 Jan 2022 11:28:23 +0000
Message-ID: <154273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154273
X-GitHub-Login: kosmonavtika
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to use add host keys to initrd for SSH using a path, `initrd-ssh.nix` will drop the first character in the filename (in the example below, the `i` in `initrd_host_rsa_key` and `initrd_host_ed25519_key`). 

```
hostKeys = [
  "/etc/ssh/initrd_host_rsa_key"
  "/etc/ssh/initrd_host_ed25519_key"
];
```

This will cause SSH in initrd to fail, because it will be looking for `/etc/ssh/nitrd_host_rsa_key` which doesn't exist.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure initrd SSH with host keys provided as paths and not as strings
2. Reboot system
3. initrd will be looking for the wrong file, i.e. `/etc/ssh/nitrd_host_rsa_key`

### Expected behavior
The expected behavior is that initrd doesn't drop the first character of the host key filename.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The problematic line seems to be this one: https://github.com/NixOS/nixpkgs/commit/d930466b7728e5515991cb73c060fc3f32bdc001#diff-2ceb0271cb3e52ffed8acd3a5f29b63999489c31245680733ea4ef66df0712c3R104. 

### Notify maintainers
@emilazy 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev
copying path '/nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.12-hardened1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335119.79c7b6a353e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154273
