From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: {i686,aarch32}-linux: `-D_FILE_OFFSET_BITS=64` should be set systemwide [if we want NixOS to run in qemu]
Date: Wed, 11 May 2022 23:04:34 +0000
Message-ID: <172626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172626
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There is a known issue with glibc's `readdir()` not working properly on 32-bit platforms when they run in `qemu` on 64-bit host and access filesystem via `9p` or `virtiofs` - a quite common case for `nixpkgs`'s test suite.
More details here: https://sourceware.org/bugzilla/show_bug.cgi?id=23960 and https://www.google.com/search?q=_FILE_OFFSET_BITS+getdents64+qemu

The workaround is to build 32-bit programs with `-D_FILE_OFFSET_BITS=64` making some fields in `struct dirent` 64-bit (that would also address possible issues with files bigger than 4GB)

It is done in https://github.com/NixOS/nixpkgs/pull/87704 but only for the programs build by `cmake`.

But the software build by non-`cmake` build systems are also affected, there is nothing special to `cmake`.

For example, `pkgs.kbd` which provides `loadfont` executable fails to enumerate files in `/etc/kbd/keymaps` (it is symlink to nix store) when nix store is on `9p`/`virtiofs`.
That means `systemd-vconsole-setup.service` always fails in `i686-linux` NixOS VMs run on `x86_64-linux`

`-D_FILE_OFFSET_BITS=64` should be set systemwide, in cc-wrapper.sh or somethere alike

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172626
