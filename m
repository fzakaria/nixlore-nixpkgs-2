From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: headless virtualbox option causes nixos-rebuild failure
Date: Fri, 28 Jan 2022 15:39:30 +0000
Message-ID: <157157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157157
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to rebuild a system with `virtualisation.virtualbox.host.headless = true`, I get the following message during nixos-rebuild:

```
building '/nix/store/6n0nkd1p2cpb0amb8krxrnd2s3qg16a7-ensure-all-wrappers-paths-exist.drv'...
Checking that Nix store paths of all wrapped programs exist... FAIL
The path /nix/store/rsxs7kp1yx03iq6vz4yyrxpsa50w345d-virtualbox-6.1.30/libexec/virtualbox/VBoxSDL does not exist!
Please, check the value of `security.wrappers."VBoxSDL".source`.
```

This problem went away when I changed the option to `false`.

### Steps to reproduce

(Untested outside of my own system)

Use the following in configuration.nix:

```
    # For local environments
    virtualbox = {
      host.enable = true;
      host.headless = true;
    };
```

Then, run `nixos-rebuild test`.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335526.6c4b9f1a2fd"`
 - channels(b): `"unstable-21.11pre318500.51bcdc4cdaa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157157
