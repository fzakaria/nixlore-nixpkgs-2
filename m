From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support all cmdline options in systemd stage 1
Date: Sun, 24 Apr 2022 19:25:29 +0000
Message-ID: <170125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170125
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are parsed by stage-1-init.sh:
- [x] console= probably not necessary since systemd handles this
- [x] init= just works
- [ ] boot.persistence=
- [ ] boot.persistence.opt=
- [x] boot.trace `systemd.log_level=debug`
- [x] debugtrace `systemd.log_level=debug`
- [x] boot.shell_on_fail `rd.systemd.debug_shell`
- [x] boot.debug1, debug1 `rd.systemd.debug_shell rd.emergency`
- [x] boot.debug1devices `rd.systemd.debug_shell rd.systemd.unit=systemd-udevd.service`
- [x] boot.debug1mounts `rd.systemd.debug_shell rd.systemd.unit=initrd-fs.target`
- [x] boot.panic_on_fail
- [x] stage1panic=1
- [x] root= handled by systemd
- [x] copytoram #291750
- [ ] findiso= wontfix? #291750

We don't need to support them all, just figure out if some of them have no alternative with systemd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170125
