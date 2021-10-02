From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Short `git diff` behavior changed, no clean way to undo
Date: Sat, 02 Oct 2021 21:19:10 +0000
Message-ID: <140320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140320
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Commit 0e7b4e60a846af1d4487ebe1218f8e07fffaa89b sets `$LESS`, and to a value that changes git behavior in an annoying way: short diff etc output now stops in the pager and needs user to press `q`, even when a pager is not needed. After exiting the pager, the output is no longer visible when typing the next shell command.

`environment.variables` does not seem to provide a mechanism to *unset* this annoying default. All I can do is read git's documentation for what it uses for `$LESS` when not set, and duplicate that in my configuration.

Many people using git on the command line won't even know what happened, and will simply have a worse git experience.

### Steps To Reproduce

Make a small change in a git repo, run `git diff`. NixOS unstable (21.11) will pause in less waiting for human input. After less exits the diff will no longer be visible.

### Expected behavior

What NixOS 21.05 did: `git diff` outputs the short diff, and the shell prompt returns with the diff visible.

### Notify maintainers

@heisenberg33

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.5, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre317242.bc9b956714e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140320
