From: "sloan-dog" <sloan-dog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consistently seeing SSL errors across nix commands for multi-user install on MacOS
Date: Wed, 09 Nov 2022 23:37:11 +0000
Message-ID: <200450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200450
X-GitHub-Login: sloan-dog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I run
```
nix-channel --update                                          
warning: error: unable to download 'https://github.com/nix-community/home-manager/archive/master.tar.gz': SSL peer certificate or SSH remote key was not OK (60); retrying in 259 ms
```
Consistently seeing this issue across any nix command that makes HTTPS calls.

Running on MacBook Pro (13-inch, M2, 2022)
MacOS 12.6.1

The massive coffee company I work for uses a service called netskope to audit, and does some man-in-the-middling with certs...

I've run into similar issues with npm installs, and had to pass along that netskope certificate as an extra argument...

### Steps To Reproduce
1. Install nix on my machine via `sh <(curl -L https://nixos.org/nix/install) --daemon`
2. Try to add a channel and update via the above command.

### Expected behavior
I expected channels to update without error

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Running commands in zsh

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
me@me ~ % nix-shell -p nix-info --run "nix-info -m"
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «string»:1:25:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200450
