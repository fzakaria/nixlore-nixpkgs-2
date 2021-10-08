From: "koenw" <koenw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockertools.buildLayeredImage fails with `jq: Argument list too long`
Date: Fri, 08 Oct 2021 00:01:31 +0000
Message-ID: <140908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140908
X-GitHub-Login: koenw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`dockertools.buildLayeredImage` fails with `/build/.attr-0: line 63: /nix/store/8v1x4xai13lj3q43b6ixgwgpvs66zmm3-jq-1.6-bin/bin/jq: Argument list too long` when building an image with many layers. `jq` is used to build a *JSON* containing the image layers, and those layers are passed to `jq` through the command line. At some point we're passing the max allowed argument list length resulting in the error.

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```
cat > docker.nix <<EOF
{ pkgs ? import <nixpkgs> {} }:

pkgs.dockerTools.buildLayeredImage {
  name = "dockertools-test";
  tag = "latest";
  contents = [
    pkgs.texlive.combined.scheme-full
  ];
}
EOF
```
2. `nix-build docker.nix`

### Expected behavior
A docker image is build successfully.

### Notify maintainers
@utdemir

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.63, NixOS, 21.05.3509.7daf35532d2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3509.7daf35532d2, nixpkgs-21.05, unstable-21.11pre321003.14aef06d9b3"`
 - nixpkgs: `/home/koen/.nix-defexpr/channels_root/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140908
