From: "cbr9" <cbr9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some 1password cli commands don't work with nix packages
Date: Wed, 13 Sep 2023 20:06:49 +0000
Message-ID: <255013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255013
X-GitHub-Login: cbr9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The 1Password CLI tool allows users to set environment variables with values pointing to a path within the 1Password vault. One of such commands is `op run`, which can be used to replace the path to the vault with its actual value for some other program. For example:
```bash
export OPENAI_API_KEY=<path/to/element>`

op run -- python main.py
```
This would run main.py, and python would receive an environment variable with the actual API key. However, this doesn't work with nix-built packages (or at least packages within /nix/store). The program will simply not run. I've tested this with some of my python scripts, in which some libraries fail to be imported, and with `chatgpt-cli`, which gets stuck and simply shows "Initializing..."

I'm not sure if this can be fixed on our side, but I'd like to clarify.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `op run` followed by any other program

### Expected behavior
The program runs to completion

### Notify maintainers
- @joelburget
- @marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.1, NixOS, 23.11 (Tapir), 23.11.20230906.0bffda1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255013
