From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install ignores custom channels?
Date: Wed, 21 Jul 2021 03:45:57 +0000
Message-ID: <130901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130901
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm trying to use my configuration.nix from my desktop on a new install and I get this error that I have zero clue how to work around.
```
[root@nixos:~]# nix-channel --list
nixos https://nixos.org/channels/nixos-21.05
nixos-unstable https://nixos.org/channels/nixos-unstable
nixpkgs-master https://github.com/NixOS/nixpkgs/archive/master.tar.gz

[root@nixos:~]# head -n 5 /mnt/etc/nixos/common-gui.nix | tail -n 1
  latest = import <nixpkgs-master> { config.allowUnfree = true; };

[root@nixos:~]# nixos-install 
building the configuration in /mnt/etc/nixos/configuration.nix...
error: file 'nixpkgs-master' was not found in the Nix search path (add it using $NIX_PATH or -I), at /mnt/etc/nixos/common-gui.nix:5:19
(use '--show-trace' to show detailed location information)

# export NIX_PATH=/root/.nix-channels:$NIX_PATH

[root@nixos:~]# nixos-install 
building the configuration in /mnt/etc/nixos/configuration.nix...
error: file 'nixpkgs-master' was not found in the Nix search path (add it using $NIX_PATH or -I), at /mnt/etc/nixos/common-gui.nix:5:19
(use '--show-trace' to show detailed location information)

[root@nixos:~]# nixos-install -I /root/.nix-channels
building the configuration in /mnt/etc/nixos/configuration.nix...
error: file 'nixpkgs-master' was not found in the Nix search path (add it using $NIX_PATH or -I), at /mnt/etc/nixos/common-gui.nix:5:19
(use '--show-trace' to show detailed location information)

```
**Notify maintainers**

there's no maintainer for tools.nix?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130901
