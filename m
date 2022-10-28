From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hedgedoc: StateDirectory= path is absolute, ignoring
Date: Fri, 28 Oct 2022 10:33:46 +0000
Message-ID: <198250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198250
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`services.hedgedoc` sets `StateDirectory=` to absolute paths, which systemd warns about and ignores:

```
systemd[1]: /etc/systemd/system/hedgedoc.service:19: StateDirectory= path is absolute, ignoring: /var/lib/hedgedoc
systemd[1]: /etc/systemd/system/hedgedoc.service:20: StateDirectory= path is absolute, ignoring: /var/lib/hedgedoc/uploads
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable hedgedoc service.
2. Check log.
3. See warning.

### Expected behavior
No warnings/ignored service settings.

### Additional context
I guess the problem starts with `services.hedgedoc.workDir` being a user configurable option (absolute path), because AFAICT, that's incompatible with StateDirectory=, which takes a relative path below `/var/lib`.

It appears this issue was fixed in becff585796094f75d0ccbe1df5418ef873897ac, but for some reason it was reverted again in 57617daaff5ed1f519b1ae4e54d48364a2649972 (commit message doesn't say why).

### Notify maintainers
TODO.

### Metadata
nixos-22.05 and nixpkgs-unstable are affected.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198250
