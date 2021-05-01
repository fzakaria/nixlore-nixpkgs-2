From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot ssh on local network by hostname
Date: Sat, 01 May 2021 22:04:34 +0000
Message-ID: <121441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121441
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Recently, trying to do `ssh` on local network, I could not do it by hostname, only by IP.  About 2 weeks ago `ssh` by hostname still worked.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable `openssh` and configure Avahi on the host:

    ```nix
    # /etc/nixos/configuration.nix
    # ...
    { # ...
      services.avahi = {
        enable = true;
        nssmdns = true;
        publish = {
          enable = true;
          addresses = true;
        };
      };
    }
    ```
2. Try to `ssh` to this machine from local network by host name, this fails with

    ```
    ssh: Could not resolve hostname alexey-macbook-nixos: Device or resource busy
    ```
**Expected behavior**
Should connect.

**Additional context**
`ssh` by IP works. `ssh` by hostname still worked about 2 weeks ago.

**Notify maintainers**

**Metadata**
The host:
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.187, NixOS, 20.09.4001.be58d0fbaa4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.4001.be58d0fbaa4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121441
