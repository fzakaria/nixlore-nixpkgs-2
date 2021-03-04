From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The option `services.httpd.adminAddr' is used but not defined.
Date: Thu, 04 Mar 2021 11:43:59 +0000
Message-ID: <115066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115066
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I build the following nixos container
```
{lib,pkgs,...}:{
  services.httpd={
    enable=true;
    virtualHosts.localhost={
      documentRoot= ./static ;
    };
  };
}
```
I get
```
sudo nixos-container create work --config-file configuration.nix
[sudo] password di paki: 
host IP is 10.233.3.1, container IP is 10.233.3.2
error: --- ThrownError ------------------------- nix-env
The option `services.httpd.adminAddr' is used but not defined.
(use '--show-trace' to show detailed location information)
/run/current-system/sw/bin/nixos-container: failed to build initial container configuration
```
**To Reproduce**
Steps to reproduce the behavior:
1. Create the above configuration.nix
2. `sudo nixos-container create work --config-file configuration.nix`

**Expected behavior**
The container `work` is sucesfully created

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 21.05.20210224.f6b5bfd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zfmxqr26bm36kmk22x2zsk0qbcd559qs-source`

/eyc/nixos/flake.lock:
```
{
  "nodes": {
    "home": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1614541364,
        "narHash": "sha256-mt6BrhjoWXCQPoUinq3htjksSzsFP9eqhahDjpyf+kY=",
        "owner": "nix-community",
        "repo": "home-manager",
        "rev": "f45c7000d544f17e5499e2ae6b505b5f705c5d61",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "home-manager",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1614191423,
        "narHash": "sha256-As8TFDUW6CMCN5zlw5dVnZiwakO1cRKYPk64rsr32uU=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "f6b5bfdb470d60a876992749d0d708ed7b6b56ca",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "home": "home",
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}

```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115066
