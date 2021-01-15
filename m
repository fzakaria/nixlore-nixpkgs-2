From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] treewide: stdenv.lib -> lib
Date: Fri, 15 Jan 2021 05:43:48 +0000
Message-ID: <109425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109425
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Further progress on #108938.  References to `stdenv.lib` are still plenty abound, to make reviewing and debugging easier I'm performing changes to entire subdirectories in separate commits (will be squashed at the end).  The process was initially manual but I've mostly automated it.

I would run the following command and discard changes on non-Nix files.
```ShellSession
$ nix-shell -p coreutils # macOS sed behaves differently
$ find pkgs/applications -type f -print0 | xargs -0 sed --in-place='' -E "s/stdenv\.lib/lib/"
```

Then I made a `step.sh`
```bash
#! /usr/bin/env nix-shell
#! nix-shell --pure -i bash -p coreutils nix

# Find the file with the evaluation error
theFile=$(nix-env -f . -qaP --xml --out-path --show-trace --meta 2>&1 >/dev/null | sed -E "s/.*'lib'.*at (.*):.*:.*/\1/" | tail -n 1)
# Print it
echo "$theFile"
# Replace the first occurence of stdenv with lib, stdenv
sed --in-place='' '0,/stdenv/s/stdenv/lib, stdenv/' "$theFile"
```

Then I ran
```ShellSession
$ while true; do ./step.sh; done
./nixpkgs/pkgs/applications/networking/mailreaders/imapfilter.nix
./nixpkgs/pkgs/applications/networking/iptraf/default.nix
./nixpkgs/pkgs/applications/networking/irc/irssi/default.nix
...
```

Whenever an error appeared, I interrupted and fixed it manually.  Some interesting errors I found after the replacement were
- `let lib = stdenv.lib` (leads to infinite recursion)

- [x] applications
- [x] data
- [ ] desktops
- [ ] development
- [x] games
- [ ] misc
- [ ] os-specific
- [x] servers
- [x] shells
- [ ] tools
- [x] top-level

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109425
base-commit: 495066a47fc259aa4fc5f7548e190fded2c7030e
