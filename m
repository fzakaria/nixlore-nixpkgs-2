From: "travbp" <travbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/bookorbit: drop nonexistent @chmod syscall group
Date: Sat, 12 Dec 2026 21:52:56 +0000
Message-ID: <601546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601546
X-GitHub-Login: travbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

`SystemCallFilter` lists `@chmod`, which is not a systemd syscall group
(`systemd-analyze syscall-filter` has `@chown` but no `@chmod`). systemd ignores
the entry and logs on every daemon-reload:

```
bookorbit.service:58: Unknown system call group, ignoring: @chmod
```

The `chmod` family is already allowed through `@system-service` (via
`@file-system`), and `~@privileged` does not remove it, so dropping the entry
leaves the effective filter unchanged and only removes the warning.

cc @iv-nn (maintainer)

- Built on platform: x86_64-linux
- Tested: a VM test of the service with this filter (applied as an override)
  passes, and the warning is gone from the journal.
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601546
base-commit: 99a61e6c29b39c59b3cfd1586b36a707c3c5c214
