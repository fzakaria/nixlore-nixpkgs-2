From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: Invalid `SystemCallFilter`
Date: Tue, 30 Nov 2021 12:36:44 +0000
Message-ID: <148009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148009
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/146268 introduced the invalid `SystemCallFilter` item `@mincore` to nginx.
`mincore` is a system call, not a systemd syscall group, so the correct syntax would be `mincore`.

What's the reason for prohibiting `mincore`? nginx is the only NixOS service where this syscall is explicitly excluded.

#### Reproduce

```bash
nixpkgsUnstable=https://github.com/NixOS/nixpkgs/archive/8a308775674e178495767df90c419425474582a1.tar.gz
extra-container shell --nixpkgs-path "fetchTarball $nixpkgsUnstable" -E '
{
  containers.tmp.config.services.nginx.enable = true;
}
' --run c systemd-analyze verify -

# => /etc/systemd/system/nginx.service:54: Unknown system call group, ignoring: @mincore
```

cc @ajs124, @Izorkin, @dasJ

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148009
