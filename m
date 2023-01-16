From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MPD fails to start
Date: Mon, 16 Jan 2023 15:37:38 +0000
Message-ID: <211103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211103
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The MPD service fails to start, it fails to set up its state and run directories in `/var/lib/mpd` and `/run/mpd`

### Steps To Reproduce
Steps to reproduce the behavior:
`services.mpd.enable = true`
```
# journalctl -u mpd
systemd[1]: Starting Music Player Daemon...
systemd[1815]: mpd.service: Failed to set up special execution directory in /var/lib: Not a directory
systemd[1815]: mpd.service: Failed at step STATE_DIRECTORY spawning /nix/store/hc13x29j9ilb5j03xwfj7h41v3lic7c1-unit-script-mpd-pre-start/bin/mpd-pre-start: Not a directory
systemd[1]: mpd.service: Control process exited, code=exited, status=238/STATE_DIRECTORY
systemd[1]: mpd.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Music Player Daemon.
```
```
# cat /nix/store/hc13x29j9ilb5j03xwfj7h41v3lic7c1-unit-script-mpd-pre-start/bin/mpd-pre-start
#!/nix/store/4xw8n979xpivdc46a9ndcvyhwgif00hz-bash-5.1-p16/bin/bash
set -e
set -euo pipefail
install -m 600 /nix/store/iddi5bdjql4lsxhr99g0c6wa0pbldf95-mpd.conf /run/mpd/mpd.conf
```
### Expected behavior

MPD starts

### Additional context

This has been broken for a long time perhaps since the last change to the directory provisioning mechanism in commit 77a849690798ae0c1acd6f5a8e8b6106ae9d11c9

### Notify maintainers

@aanderse @rnhmjoj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.3-zen1, NixOS, 23.05 (Stoat), 23.05pre441223.35f1f865c03`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos-22.11, nixos-unstable, nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211103
