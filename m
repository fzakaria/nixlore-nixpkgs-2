From: "rafael-brandao" <rafael-brandao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix won't escape '%' char in systemd configurations.
Date: Tue, 05 Jul 2022 02:28:44 +0000
Message-ID: <180190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180190
X-GitHub-Login: rafael-brandao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When setting up a proxy URL in `/etc/nixos/configuration.nix`, if this proxy URL contains a password that includes a `%` char, it won't be correctly escaped in `/etc/systemd/system/nix-daemon.service.d/overrides.conf`, leading to proxy permission denied errors when nix-daemon tries to download anything from the internet.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure proxy in system-wide `/etc/nixos/configuration.nix`:
```nix
{config, lib, pkgs, ...}:

{
  networking.proxy.default = "http://me:Complex%passwD@proxy.my-company:1234";

# rest of system configuration ....
}
```
2. run `sudo nixos-rebuild switch`
3. run `cat /etc/systemd/system/nix-daemon.service.d/overrides.conf`
```ini
[Unit]
RequiresMountsFor=/nix/store
X-Restart-Triggers=/nix/store/<some-hash>-nix.conf

[Service]
Environment="all_proxy=http://me:Complex%passwD@proxy.my-company:1234"
Environment="ftp_proxy=http://me:Complex%passwD@proxy.my-company:1234"
Environment="http_proxy=http://me:Complex%passwD@proxy.my-company:1234"
Environment="https_proxy=http://me:Complex%passwD@proxy.my-company:1234"
Environment="rsync_proxy=http://me:Complex%passwD@proxy.my-company:1234"

# other systemd service configurations go below...
```
### Expected behavior
File `/etc/systemd/system/nix-daemon.service.d/overrides.conf` to be correctly escaped in the `%` char (by adding another `%` before it, as expected by systemd), like the following below:
```ini
[Unit]
RequiresMountsFor=/nix/store
X-Restart-Triggers=/nix/store/<some-hash>-nix.conf

[Service]
Environment="all_proxy=http://me:Complex%%passwD@proxy.my-company:1234"
Environment="ftp_proxy=http://me:Complex%%passwD@proxy.my-company:1234"
Environment="http_proxy=http://me:Complex%%passwD@proxy.my-company:1234"
Environment="https_proxy=http://me:Complex%%passwD@proxy.my-company:1234"
Environment="rsync_proxy=http://me:Complex%%passwD@proxy.my-company:1234"

# other systemd service configurations go below...
```
### Screenshots

### Additional context
For now, I have to manually edit the `/etc/systemd/system/nix-daemon.service.d/overrides.conf` and execute the following commands:
```console
[me@system:~]$ sudo systemctl daemon-reload
[me@system:~]$ sudo systemctl restart nix-daemon.service
```
### Notify maintainers
@[ajs124](https://github.com/ajs124)
@[dotlambda](https://github.com/dotlambda)
@[Ma27](https://github.com/Ma27)
@[fabaff](https://github.com/fabaff)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[me@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.18.0, NixOS, 22.11 (Raccoon), 22.11.20220526.83658b2`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.9.1`
- channels(root): `"nixos"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180190
