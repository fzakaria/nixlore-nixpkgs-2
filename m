From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub splashImage w/o filename ext could fail nicer
Date: Mon, 07 Mar 2022 17:36:56 +0000
Message-ID: <163187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163187
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to provide a `splashImage` file that does not have a filename extension fails in the installation script.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Populate `boot.loader.grub.splashImage` with a path that lacks a filename extension.
2. `nixos-rebuild switch`

### Expected behavior
If it is the case that grub requires a filename extension, I'd like my build to fail with a message saying that.

### Additional context

https://github.com/NixOS/nixpkgs/blob/38639e08a03681159e1cd406b02a75b0bc9bcb15/nixos/modules/system/boot/loader/grub/install-grub.pl#L367-L390

```
substr outside of string at /nix/store/[nsixz776jams2gprxzc43ly86bgp3iz4-install-grub.pl](http://nsixz776jams2gprxzc43ly86bgp3iz4-install-grub.pl/) line 380.
Use of uninitialized value in concatenation (.) or string at /nix/store/[nsixz776jams2gprxzc43ly86bgp3iz4-install-grub.pl](http://nsixz776jams2gprxzc43ly86bgp3iz4-install-grub.pl/) line 380.
```

### Notify maintainers
Not sure who maintains this. Blame points at @samueldr, #40462.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.26, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"nixos"`
 - channels(mightyiam): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163187
