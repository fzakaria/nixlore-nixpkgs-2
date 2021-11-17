From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.mjolnir.pantalaimon.options has no effect
Date: Wed, 17 Nov 2021 06:48:24 +0000
Message-ID: <146350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146350
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `services.mjolnir.pantalaimon.options` option has no effect.

For example, given the following config:
```
  services.mjolnir = {
    homeserverUrl = "http://localhost:8008";

    pantalaimon = {
      enable = true;
      username = "...";
      passwordFile = "...";
      options.listenPort = 8100;
    };
  };
```
running `nixos-rebuild switch` and then inspecting with `nixos-option services.pantalaimon-headless.instances` gives:
```
Value:
{ mjolnir = {
  dataPath = "/var/lib/pantalaimon-mjolnir";
  extraSettings = { };
  homeserver = "http://localhost:8008";
  listenAddress = "localhost";
  listenPort = 8009;
  logLevel = "warning";
  ssl = true;
}; }
```
Note that the port is wrong.

If I manually add `services.pantalaimon-headless.instances.mjolnir.listenPort = 8100;` then I can achieve the desired affect, but that is not a great situation.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use the above config
2. observe that it's listening on the wrong port

### Expected behavior

the setting should work

### Notify maintainers

@jojosch

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(root): `"nixos-21.11pre331460.931ab058daa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: pantalaimon
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146350
