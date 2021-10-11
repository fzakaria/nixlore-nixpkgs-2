From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unstable pulumi gcp plugin SHA mismatch
Date: Mon, 11 Oct 2021 16:41:30 +0000
Message-ID: <141271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141271
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
try to deploy pulumi from an unstable branch

### Steps To Reproduce
Steps to reproduce the behavior:
1. install pulumi from the unstable branch
2. Error in GCP plugin depandancy
```
unpacking channels...
building Nix...
building the system configuration...
these 5 derivations will be built:
  /nix/store/iy2rx9p1d3jq2w06iafxzi01hhgl48lx-pulumi-resource-gcp-v5.22.0-linux-amd64.tar.gz.drv
  /nix/store/3gbmpbb7gq011xiq8j0jzppiyfyh1fnm-pulumi-3.14.0.drv
  /nix/store/vncmjyj8k3l6jc3rb0l28pj4qxz1jh13-user-environment.drv
  /nix/store/0g4w894zx885rjcxdaw4k068riyqk63w-etc.drv
  /nix/store/d0bqbncizvqi6rw37yfin6i307jl43zb-nixos-system-p53-nixos-21.05.3761.93ca5ab64f7.drv
building '/nix/store/iy2rx9p1d3jq2w06iafxzi01hhgl48lx-pulumi-resource-gcp-v5.22.0-linux-amd64.tar.gz.drv'...

trying https://api.pulumi.com/releases/plugins/pulumi-resource-gcp-v5.22.0-linux-amd64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   121  100   121    0     0    120      0  0:00:01  0:00:01 --:--:--   120
100 38.7M  100 38.7M    0     0  24.6M      0  0:00:01  0:00:01 --:--:-- 24.6M
error: hash mismatch in fixed-output derivation '/nix/store/iy2rx9p1d3jq2w06iafxzi01hhgl48lx-pulumi-resource-gcp-v5.22.0-linux-amd64.tar.gz.drv':
         specified: sha256-Hs0f7nrAwjxIJgp6DvolMqQY2XntFEcTZfq9xjdJRz0=
            got:    sha256-UP34bDPIUtiWhc3wlu7FxHKicUz7ujTmtuzEhBXEdDk=
error: 1 dependencies of derivation '/nix/store/3gbmpbb7gq011xiq8j0jzppiyfyh1fnm-pulumi-3.14.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vncmjyj8k3l6jc3rb0l28pj4qxz1jh13-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0g4w894zx885rjcxdaw4k068riyqk63w-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d0bqbncizvqi6rw37yfin6i307jl43zb-nixos-system-p53-nixos-21.05.3761.93ca5ab64f7.drv' failed to build
````

### Expected behavior
pulu to be deployed

### Notify maintainers

@ghuntley
@peterromfeldhk
@jlesquembre
@cpcloud

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
``````
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05.3761.93ca5ab64f7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - channels(root): `"home-manager-21.05, nixos-21.05.3761.93ca5ab64f7, unstable-21.11pre322215.9bf75dd50b7"`
 - channels(mudrii): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141271
