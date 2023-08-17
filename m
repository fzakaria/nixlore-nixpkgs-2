From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Caddyfile gets created differently in unstable compared to 23.05
Date: Thu, 17 Aug 2023 08:02:15 +0000
Message-ID: <249698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249698
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I don't know if this is a bug or expected behaviour, but I've found that the caddyfile gets built differently depending on whether I'm using the unstable module or the 23.05 module with a base of 23.05. Specifically, it seems that the location of the contents of `extraConfig` in the caddyfile change.

In 23.05 (caddy version 2.6.x), I find that the contents of the caddyfile are added in the following sequence:
```
globalConfig

extraConfig

Virtual Hosts
```
However, using unstable, it's changed to:
```
globalConfig

Virtual Hosts

extraConfig
```
Now this is a problem because I use `extraConfig` to define a few common variables which are then used by my virtual hosts. Can this behaviour be changed or made explicit? Or can we have a `prependedConfig` option which comes after `globalConfig` but before Virtual Hosts?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the unstable caddy module on a nixos 23.05 installation
2. Have a global config section, an extra Config section, and a few virtual hosts
3. `nixos-rebuild` and then check the way the caddyfile is made.

### Expected behavior
The caddyfile to be made in the same way as it was in 23.05.

### Notify maintainers
@emilylange - Pinging you because I see that you're the one who updated the package to the 2.7.x series.

### Metadata
```console
[user@system:~]$ nix shell nixpkgs/nixos-23.05\#nix-info --command nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.20230816.b30c686`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249698
