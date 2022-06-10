From: "RobbieGM" <RobbieGM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ~~Blacklisted kernel modules~~ hardened kernel causes mouse to not function
Date: Fri, 10 Jun 2022 01:26:23 +0000
Message-ID: <177115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177115
X-GitHub-Login: RobbieGM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the [hardened profile](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/hardened.nix), my Rosewill neon M60 mouse no longer works.

### Steps To Reproduce
Unfortunately reproducing this may or may not require having my exact mouse. But using the hardened profile caused it to no longer work.

### Expected behavior
The mouse should function. Obviously I don't expect you to make a substitute kernel module for the qnx ones (which were suggested to be potentially insecure), but maybe a warning in the configuration file is in order.

### Additional context
After comment-bisecting a copy of hardened.nix, I found that blacklisting the "qnx4" and/or "qnx6" module caused the issue (I didn't bother doing the last bisection.)

### Notify maintainers

@joachifm @emily

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43-hardened1, NixOS, 22.05 (Quokka), 22.05.518.7a20c208aac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177115
