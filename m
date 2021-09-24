From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.pytest-xdist is non-deterministic
Date: Fri, 24 Sep 2021 07:41:14 +0000
Message-ID: <139292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139292
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

My ulteriour goal is o track down why python-xdist's tests fail occasionally for me. A step in that direction is to try to rebuild a package locally a few times. Unfortunately the package is not deterministic:

```
$ nix build -f . python39Packages.pytest-xdist --rebuild
error: derivation '/nix/store/vxlbh98pfhzvwpyq1xqmd1wgdj0zk6c9-python3.9-pytest-xdist-2.3.0.drv' may not be deterministic: output '/nix/store/vgdj386fvjdk3fjjpb70swibmly2r38f-python3.9-pytest-xdist-2.3.0' differs
```

### Notify maintainers

@dotlambda 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.3, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixos-21.11pre317242.bc9b956714e"`
 - channels(slyfox): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python39Packages.pytest-xdist
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139292
