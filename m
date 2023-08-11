From: "Jorropo" <Jorropo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kubo: default installation gives `null` `API` field instead of some unix domain socket
Date: Fri, 11 Aug 2023 01:16:24 +0000
Message-ID: <248447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248447
X-GitHub-Login: Jorropo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
We got theses reports of Kubo panicing on startup due to probably an empty `API` field https://github.com/ipfs/kubo/issues/10056. This is a bug in our software however I belive this is also a bug in:
https://github.com/NixOS/nixpkgs/blob/cf73a86c35a84de0e2f3ba494327cf6fb51c0dfd/nixos/modules/services/network-filesystems/kubo.nix#L186
Because a Kubo daemon without an API listener is borderline useless, your choice to change to a unix socket (https://github.com/NixOS/nixpkgs/commit/f2be3ae30d960b2f7f1c816d9cab43000556fd0a) makes sense however I think some default got lost and now it is set to `Null`.

Given I am not a Nix user myself I got help from @justinabrahms to fill in the template, thx :heart:.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `services.kubo.enable = true` to `/etc/nixos/configuration.nix`
1. `sudo nixos-rebuild switch`
1. `systemctl status ipfs` notice it's failing with a panic.

### Expected behavior
After installation Kubo daemon should start and the RPC should be usable by a permissioned user.

### Notify maintainers

@Luflosi

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.05 (Stoat), 23.05.2064.53657afe297`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(abrahms): `""`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248447
