From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: current system in binfmt.emulatedSystems breaks with Too many levels of symbolic links
Date: Sun, 26 Feb 2023 16:16:41 +0000
Message-ID: <218465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218465
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On `x` system, after setting `boot.binfmt.emulatedSystems = [ "x" ];`, bash stops working for any command:
```
-bash: /run/current-system/sw/bin/ls: Too many levels of symbolic links
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Given `aarch64-linux system`
2. `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`
3. `nixos-rebuild switch`
4. bash breaks, unable to rollback from the terminal.

### Expected behaviour
Such values of `boot.binfmt.emulatedSystems` should be disallowed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218465
