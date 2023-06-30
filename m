From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tinc always fail after nixos-rebuild switch
Date: Fri, 30 Jun 2023 13:58:07 +0000
Message-ID: <240727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240727
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

tinc service always fail after nixos-rebuild switch, and restart the systemd service manually can fix it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. change some nixos configuration about tinc, and run `nixos-rebuild switch`.
2. use `ip a` to check the tinc interface, and find it has no ip addr.
3. run `systemctl restart tinc.xxx.service`, and find out that the tinc network fixed.

### Expected behavior

The tinc network is automaticly restart successfully after `nixos-rebuild switch`.

### Screenshots
```
6月 30 21:16:31 home-pc tincd[1912]: Got Terminated signal
6月 30 21:16:31 home-pc tincd[1912]: Closing connection with XXXXX
6月 30 21:16:31 home-pc systemd[1]: Stopping Tinc Daemon - tinc0...
6月 30 21:16:31 home-pc tincd[1912]: Terminating
6月 30 21:16:31 home-pc systemd[1]: tinc.tinc0.service: Deactivated successfully.
6月 30 21:16:31 home-pc systemd[1]: Stopped Tinc Daemon - tinc0.
6月 30 21:16:31 home-pc systemd[1]: tinc.tinc0.service: Consumed 6min 28.871s CPU time, received 37.2G IP traffic, sent 1.5G IP traffic.
6月 30 21:16:40 home-pc systemd[1]: Starting Tinc Daemon - tinc0...
6月 30 21:16:40 home-pc systemd[1]: Started Tinc Daemon - tinc0.
6月 30 21:16:40 home-pc tincd[76260]: tincd 1.1pre18 (Jan  1 1980 00:00:00) starting, debug level 3
6月 30 21:16:40 home-pc tincd[76260]: Warning: insecure file permissions for Ed25519 private key file `/nix/store/j4qk6aphywy9wlkp37m9fyqv1xxdgcrf-tinc_ed25519_key.priv'!
6月 30 21:16:40 home-pc tincd[76260]: Warning: insecure file permissions for RSA private key file `/nix/store/3znhpxk78bnfr3glis864q9s75w5zav0-tinc_rsa_key.priv'!
6月 30 21:16:40 home-pc tincd[76260]: /dev/net/tun is a Linux tun/tap device (tap mode)
6月 30 21:16:40 home-pc tincd[76260]: Listening on 0.0.0.0 port XXXXX
6月 30 21:16:40 home-pc tincd[76260]: Ready
6月 30 21:16:55 home-pc tincd[76260]: Autoconnecting to XXXXX
6月 30 21:16:55 home-pc tincd[76260]: Trying to connect to XXXXX
6月 30 21:16:55 home-pc tincd[76260]: Connected to XXXXX
6月 30 21:16:55 home-pc tincd[76260]: Connection with XXXXX activated
6月 30 21:16:55 home-pc tincd[76260]: UDP address of XXXXX set to XXXXX port XXXXX
6月 30 21:16:55 home-pc tincd[76260]: UDP address of XXXXX set to XXXXX port XXXXX
6月 30 21:16:56 home-pc tincd[76260]: Can't write to Linux tun/tap device (tap mode) /dev/net/tun: Input/output error
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@minijackson @mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"                                                           130 ↵
- system: `"x86_64-linux"`
- host os: `Linux 6.3.5, NixOS, 23.11 (Tapir), 23.11.20230605.7409480`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.13.3`
- nixpkgs: `/nix/store/jzbrxi44g3z3320b6k60nvp3kfw01ja1-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240727
