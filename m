From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: raft-canonical is broken
Date: Fri, 29 Jul 2022 18:11:30 +0000
Message-ID: <183759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183759
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... on both [nixos-unstable](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.raft-canonical.x86_64-linux) and [nixpkgs-unstable](https://hydra.nixos.org/job/nixpkgs/trunk/raft-canonical.aarch64-linux). Looks like a test failed.

This at least prevents `lxd`(and therefore `waydroid`) from being built on Linux.

### Build log
```
make  check-TESTS
...
tcp_connect/closeDuringHandshake                            [ ERROR ]
Error: test/integration/test_uv_tcp_connect.c:46: assertion failed: status == result->status (0 == 13)
Error: child killed by signal 6 (Aborted)
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183759
