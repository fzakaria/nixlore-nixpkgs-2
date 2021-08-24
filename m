From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fluxcd 0.16.2 broken
Date: Tue, 24 Aug 2021 10:10:14 +0000
Message-ID: <135539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135539
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Bootstrap does not create the correct versions of imagerepositories. See https://github.com/fluxcd/flux2/issues/759 for more detail.

### Steps To Reproduce
Steps to reproduce the behavior:
1. run flux bootstrap with `--components-extra=image-reflector-controller,image-automation-controller`
2. run `kubectl get crd imagerepositories.image.toolkit.fluxcd.io -oyaml`

### Expected behavior
`storedVersion` should be `v1beta1` but is `v1alpha2`

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
https://github.com/fluxcd/flux2/issues/759

### Notify maintainers
@jlesquembre 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210503_6d2553a`
 - channels(davidsmith): `"nixos-20.09.4393.068984c00e0, nixpkgs-20.09.4393.068984c00e0, unstable-21.11pre310022.14b0f20fa1f"`
 - nixpkgs: `/Users/davidsmith/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135539
