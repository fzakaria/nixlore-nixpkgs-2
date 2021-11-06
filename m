From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTest stdout blocking is hard to troubleshoot
Date: Sat, 06 Nov 2021 12:34:13 +0000
Message-ID: <144875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144875
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When a process detaches and holds on to stdout, the test runner has to "choose" between accepting partial stdout data or blocking. Since #142747, we are making the sensible, non-flaky choice.
However, tests that block "for no apparent reason" aren't fun. For instance, `xclip -i` forks a process to retain the clipboard state. I would estimate that few people know about this behavior and even fewer are aware of the interplay with stdout. This must be very frustrating when you encounter it without knowing about the potential cause.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Revert #144872 or write a test invoking `xclip -i` or some other command that detaches.
2. Test suite hangs

### Expected behavior

#### Solution: detect the scenario and warn

We could detect this situation and warn about it.
When the command returns its exit code, we could fork a thread that waits a couple of seconds and then prints a warning.
As soon as we have a complete stdout, we kill the thread.

#### Solution: improve the interface

The test runner does as we say.
Currently it can't do that because we don't say enough. We need to discern at least these two use cases:
a. Run a command
b. Read from a command

A method for detaching a command would also be nice, but that's already covered with (a) and `$cmd >&2 &`

We could create distinct methods for these purposes and change the tests to use the new method(s) as appropriate.

Sadly mypy doesn't report unused return values yet (https://github.com/python/mypy/issues/2499)

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

Not sure exactly who, but perhaps @tfc @andir @dasJ

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144875
