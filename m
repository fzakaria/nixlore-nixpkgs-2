From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: profile should re-read env var settings when changed
Date: Tue, 22 Feb 2022 11:55:35 +0000
Message-ID: <161358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161358
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

right now /etc/profile looks at `__NIXOS_SET_ENVIRONMENT_DONE=1` to determine when to read the environment variables. This is meant to avoid loading the vars in subshells.

However, when a new system is activated, this does not reload the env vars.

Instead, it should check something like `__NIXOS_SET_ENVIRONMENT_DONE=current-system-hash`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. change an env var in the config
2. `nixos-rebuild switch`
3. open a terminal => var unchanged

### Expected behavior

New env vars available in new terminal windows

### How to fix

[This line](https://github.com/NixOS/nixpkgs/blob/38346f64616c3176f73ad0f20e51557ec0f3d75d/nixos/modules/config/shells-environment.nix#L197) could be set to `$out` maybe?

And then all shells have checks like https://github.com/NixOS/nixpkgs/blob/073ca0094b916a11f42b4a82654c5d9b0c9db7eb/nixos/modules/programs/bash/bash.nix#L121 but it would be easier to move the check to the environment file instead and return early.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161358
