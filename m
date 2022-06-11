From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `atftpd` is not serving the correct path
Date: Sat, 11 Jun 2022 12:52:43 +0000
Message-ID: <177281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177281
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`services.atftpd` is not setting correct path that is set in `services.atftpd.root`

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```nix
services.atftpd={
	enable = true;
	root = /srv/tftp; # <- this line does not work
	extraOptions = [
	"--bind-address 10.11.0.1"
	  "--verbose=7"
	  "/srv/tftp"   ### <- this line is necessary
	];
	};
```
if "/srv/tftp" is not given in `extraOptions`, then tftp will serve `/nix/store/aqkh5vs1l7jdba1s936bw0dpd1iiaayb-tftp`.

### Expected behavior
The path set in services.atftpd.extraOptions should be served.

### Screenshots
If applicable, add screenshots to help explain your problem.

I paste the generated `/etc/systemd/system/atftpd.service` as follows:
```
[Unit]
After=network.target
Description=TFTP Server

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/snyv674qd9gsg8j1in9wwpa5l6ns1nxj-glibc-locales-2.34-210/lib/locale/locale-archive"
Environment="PATH=/nix/store/y72i4llqf5zxvdp6b3j7ysixpdrid7qr-coreutils-9.1/bin:/nix/store/lxd4xas5jkkf4q2gnb9v8iss3lpgh4jh-findutils-4.9.0/bin:/nix/store/z3q9q9549ci7kbdgyq99r6crnvrky6v3-gnugrep-3.7/bin:/nix/store/j8hcaam4dpv1ys2bnxijwxqiy0si0pzk-gnused-4.8/bin:/nix/store/4c022pyxsr5lwaghbj9s3w0lbqnqzi1l-systemd-250.4/bin:/nix/store/y72i4llqf5zxvdp6b3j7ysixpdrid7qr-coreutils-9.1/sbin:/nix/store/lxd4xas5jkkf4q2gnb9v8iss3lpgh4jh-findutils-4.9.0/sbin:/nix/store/z3q9q9549ci7kbdgyq99r6crnvrky6v3-gnugrep-3.7/sbin:/nix/store/j8hcaam4dpv1ys2bnxijwxqiy0si0pzk-gnused-4.8/sbin:/nix/store/4c022pyxsr5lwaghbj9s3w0lbqnqzi1l-systemd-250.4/sbin"
Environment="TZDIR=/nix/store/2gwcg7qi7p4pg83pyibmhg76dc65zlyp-tzdata-2022a/share/zoneinfo"



ExecStart=/nix/store/69nm6n4rnn1rfhicb3wrgdncxylh334d-atftp-0.7.5/sbin/atftpd --daemon --no-fork --bind-address 10.11.0.1 --verbose=7 /srv/tftp /nix/store/aqkh5vs1l7jdba1s936bw0dpd1iiaayb-tftp
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11pre384129.e0169d7a9d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0`
 - channels(root): `"android, nixos"`
 - channels(astrojhgu): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177281
