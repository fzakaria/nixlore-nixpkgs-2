From: "happycorsair" <happycorsair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: util-linux: write utility is broken (no setgid enabled, bad group ownership)
Date: Sat, 24 Sep 2022 15:13:02 +0000
Message-ID: <192777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192777
X-GitHub-Login: happycorsair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`write` utility should have access to `/dev/pts/*` files in order to allow users to communicate with each other.

In other distros `write` utility binary file is owned by group `tty` and has `setgid` enabled.

E.g. `write` binary in Void Linux looks like this:
`-rwxr-sr-x 1 root tty 22664 May 13 18:08 /usr/bin/write`

`write` binary in NixOS:
`-r-xr-xr-x 1 root root 27184 Jan  1  1970 /nix/store/6gi8g7xmgh0bmsdxiyfwqvh2gax81d0a-system-path/bin/write`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Just run `write` command. The output is smth. like: `write: effective gid does not match group of /dev/pts/1`.

### Expected behavior
`write` utility behaves in a proper way.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192777
