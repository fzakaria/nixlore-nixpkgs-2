From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smokeping cannot restart
Date: Tue, 25 Apr 2023 21:40:20 +0000
Message-ID: <228207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228207
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When we reloading the smokeping systemd service, we receive the error message "ln: failed to create symbolic link '/var/lib/smokeping/css/css': Read-only file system", because the preStart section can't recreate symbolic links"

### Steps To Reproduce
Steps to reproduce the behavior:
`systemctl restart smokeping`

### Expected behavior
The **smokeping** restart correctely without error

### Screenshots
```console
ln: failed to create symbolic link '/var/lib/smokeping/css/css': Read-only file system
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/jkv35nzx1nh8g0d5p94k8i4zjg8j8i37-nix-info
copying path '/nix/store/jkv35nzx1nh8g0d5p94k8i4zjg8j8i37-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 23.05 (Stoat), 23.05.20230420.1dc2054`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228207
