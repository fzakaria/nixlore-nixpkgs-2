From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nftables triggers kernel panics when "socket cgroupv2" expressions are being used
Date: Mon, 11 Oct 2021 04:31:14 +0000
Message-ID: <141228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141228
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Adding a rule that contains a socket cgroupv2 expression ([example](https://github.com/poscat0x04/nixos-configuration/blob/bb08132face479857fc7754d6c8da70d9b7625aa/modules/networking/firewall.nix#L53)) to nftables triggers a kernel after a short delay (~1s).

### Steps To Reproduce
Steps to reproduce the behavior:
1. use the latest linux kernel (linuxPackages_latest)
2. create the following file:
```
table ip tpxy {
  chain prerouting {
    type filter hook prerouting priority mangle; policy accept;
    socket cgroupv2 level 1 "system.slice" accept
  }
}
```
3. run `sudo nft -f YOUR_FILE_NAME`
4. wait for a few seconds

### Expected behavior
Clearly it should not cause a kernel panic

### Additional context
I've heard from an Arch Linux user that this expression works on Arch and does not trigger a kernel panic, so I think this might have something to do with NixOS's kernel config? IDK. But again, I've never verified his claim on an Arch machine myself.


### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.10, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/nix/store/bjq298kb21bmvyad0ks3r78mvyklc1kq-source`
 
btw I'm using my own [fork](https://github.com/poscat0x04/nixpkgs/tree/dev) of nixpkgs, which is basically just nixos-unstable with some unmerged PR cherry-picked in.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141228
