From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemd-coredump` fails on (some) cross-compiled systems
Date: Sun, 29 Jan 2023 17:30:02 +0000
Message-ID: <213408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213408
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On an `armv7l-linux` machine cross-compiled from `x86_64-linux`, `systemd-coredump` breaks with these errors in the journal:

```
systemd-coredump[24337]: Not enough arguments passed by the kernel (3, expected 7).
```

Inspecting `/etc/sysctl.d/50-coredump.conf` on the affected system, we can see that `kernel.core_pattern` is configured correctly with 7 parameters:

```
kernel.core_pattern=|/nix/store/0cgma6r9rkisk4llzrkmina3cqrqb895-systemd-armv7l-unknown-linux-gnueabihf-251.10/lib/systemd/systemd-coredump %P %u %g %s %t %c %h 
```

But the parameters are being truncated! It looks like [the limit is 127 characters](https://www.kernel.org/doc/Documentation/sysctl/kernel.txt):

```
$ sysctl kernel.core_pattern
kernel.core_pattern = |/nix/store/0cgma6r9rkisk4llzrkmina3cqrqb895-systemd-armv7l-unknown-linux-gnueabihf-251.10/lib/systemd/systemd-coredump %P %u %
```

The derivation name on a cross-compiled system is longer than on an ordinary system. That length difference is what causes the truncation to happen only on a cross-compiled system.

### Steps To Reproduce

1. Build a system with `nixpkgs.crossSystem.system = "armv7l-linux"`. (Other cross-compiled architectures probably work too.)
2. `sysctl kernel.core_pattern` prints a truncated pattern with fewer than 7 parameters.

### Expected behavior

`kernel.core_pattern` should be configured correctly (i.e. not truncated) regardless of how the system was built.

### Notify maintainers

@NixOS/systemd 

### Metadata

```
 - system: `"armv7l-linux"`
 - host os: `Linux 6.1.8, NixOS, 22.11 (Raccoon), 22.11.20230127.cc4bb87`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213408
