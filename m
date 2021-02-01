From: "dps-910" <dps-910@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iTerm2 does not install and it doesn't see the Xcode command line tools
Date: Mon, 01 Feb 2021 23:27:30 +0000
Message-ID: <111617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111617
X-GitHub-Login: dps-910
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I try to install iTerm2 on macOS Catalina 10.15.7 and I am unable to.


### Steps to reproduce
```nix
$ nix-env -I iterm2
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
installing 'iterm2-3.3.9'
these derivations will be built:
  /nix/store/i77fbkfn932vc65s67f65nwx6ian69iz-iterm2-3.3.9.drv
building '/nix/store/i77fbkfn932vc65s67f65nwx6ian69iz-iterm2-3.3.9.drv'...
unpacking sources
unpacking source archive /nix/store/q9m2g2rnydz0didj4ag7yfsb59843y99-source
source root is source
patching sources
applying patch /nix/store/fwdhwxd3qs62k9w8gddl45q6wk88fiyk-disable_updates.patch
patching file sources/iTermPreferences.m
Hunk #1 succeeded at 274 (offset 85 lines).
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/rq1inyhyr4gddgc5gxdid38iwn7769d7-bash-4.4-p23/bin/bash Nix
xcodebuild -parallelizeTargets -target iTerm2 -scheme iTerm2 -configuration Deployment -derivedDataPath . CODE_SIGN_IDENTITY= DEVELOPMENT_TEAM= && \
chmod -R go+rX Build/Products/Deployment
xcode-select: error: tool 'xcodebuild' requires Xcode, but active developer directory '/Library/Developer/CommandLineTools' is a command line tools instance
make: *** [Makefile:44: Nix] Error 1
builder for '/nix/store/i77fbkfn932vc65s67f65nwx6ian69iz-iterm2-3.3.9.drv' failed with exit code 2
error: build of '/nix/store/i77fbkfn932vc65s67f65nwx6ian69iz-iterm2-3.3.9.drv' failed
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(david): `"home-manager, darwin, nixpkgs-21.03pre266846.417b19df406"`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111617
