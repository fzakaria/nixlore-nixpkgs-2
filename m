From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: store upgrade causes ca-derivations deadlock
Date: Fri, 10 Jun 2022 07:48:42 +0000
Message-ID: <177142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177142
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I updated Nix from 2.8.1 to 2.9 (as part of a NixOS build from the nixos-unstable channel). This update requires a Nix store schema upgrade. With ca-derivations enabled, the schema upgrade waits for exclusive access to the Nix store, but never obtains it, as the `switch-to-configuration` process itself is locking the store.

The concrete error produced by `switch-to-configuration`:
```
waiting for exclusive access to the Nix store for ca drvs...
```
(the process then hangs indefinitely)

The concrete process that holds the store locked during `switch-to-configuration`:
```
/nix/store/<hash>-nix-2.9.0/bin/nix-env --list-generations -p /nix/var/nix/profiles/system --option build-users-group
```
In the end, removing the lock file manually worked:
```console
$ sudo rm /nix/var/nix/db/big-lock
```
### Expected behaviour
The schema upgrade should be a seamless part of `switch-to-configuration`. `switch-to-configuration` should not hold the Nix store locked.

### Metadata

My NixOS are here: https://github.com/ners/NixOS
```console
$ nix shell nixpkgs#nix-info -c nix-info -m  
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.05 (Quokka), 22.05.20220609.e5556c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0`
 - nixpkgs: `/etc/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177142
