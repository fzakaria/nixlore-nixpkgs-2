From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin.apple_sdk.frameworks.System appears to be broken (aarch64-darwin)
Date: Mon, 07 Mar 2022 22:51:24 +0000
Message-ID: <163215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163215
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

System.framework System.tbd symlink is broken and causes linker to fail (on aarch64-darwin).

nixpkgs rev 1fc7212a2c3992eedc6eedf498955c321ad81cc2

### Steps To Reproduce
Steps to reproduce the behavior:
```shell
$ cd /nix/store/ii0zyfqjjl10ww62735ngaxshlbrfnnn-apple-framework-System-11.0.0
$ cd Library/Frameworks/System.framework
$ readlink System.tbd # => Versions/Current/System.tbd
$ cd Versions/Current/
$ readlink System.tbd # => ../../../../../../usr/lib/libSystem.B.tbd
$ realpath ../../../../../../usr/lib/libSystem.B.tbd # => realpath: ../../../../../../usr/lib/libSystem.B.tbd: No such file or directory
```
### Expected behavior

Symlink not to be broken

### Notify maintainers

@NixOS/darwin-maintainers

### Metadata
(irrelevant, found this from flake pinned nixpkgs 1fc7212a2c3992eedc6eedf498955c321ad81cc2)
```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(mark): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/09nmz4s952xg31z18qqc47vp7lanvdk3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163215
