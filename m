From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: userns for nixbld?
Date: Thu, 17 Dec 2020 09:30:57 +0000
Message-ID: <107090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107090
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In a multi-user installation of nix, the builders do not have uid and gid mappings to use user namespaces. Adding them manually does not work, as `/etc/subuid` and `/etc/subgid` are not in the sandbox.

**To Reproduce**
```nix
# default.nix
{ pkgs ? import <nixpkgs> { }, ... }:

let
  imageAmd64 = pkgs.dockerTools.buildImage {
    name = "hello";
    config.Cmd = [ "${pkgs.hello}/bin/hello" ];
  };
  imageArm64 = pkgs.pkgsCross.aarch64-multiplatform.dockerTools.buildImage {
    name = "hello";
    config.Cmd = [ "${pkgs.hello}/bin/hello" ];
  };
in pkgs.runCommand "oci-dir-hello" { nativeBuildInputs = [ pkgs.buildah ]; } ''
  buildah manifest create --all hello-list "docker-archive:${imageAmd64}" "docker-archive:${imageArm64}"
  buildah manifest push --all --format v2s2 --purge hello-list "oci:$out:latest"
''
```
```console
$ nix-build default.nix
these derivations will be built:
  /nix/store/d764hn715ri08xxyvja6zc2bm528lbyi-oci-dir-hello.drv
building '/nix/store/d764hn715ri08xxyvja6zc2bm528lbyi-oci-dir-hello.drv'...
WARN error reading allowed ID mappings: error reading subuid mappings for user "nixbld" and subgid mappings for group "nixbld": open /etc/subuid: no such file or directory
WARN Found no UID ranges set aside for user "nixbld" in /etc/subuid.
WARN Found no GID ranges set aside for user "nixbld" in /etc/subgid.
Error: error writing "allow" to setgroups: write /proc/9/setgroups: operation not permitted
ERRO error opening "allow" to /proc/9/setgroups: write /proc/9/setgroups: operation not permitted
ERRO (unable to determine exit status)
builder for '/nix/store/d764hn715ri08xxyvja6zc2bm528lbyi-oci-dir-hello.drv' failed with exit code 1
error: build of '/nix/store/d764hn715ri08xxyvja6zc2bm528lbyi-oci-dir-hello.drv' failed
```
**Expected behavior**
If it's decided builders should have access to user namespaces, we should allow user namespaces and this should build a multi-architecture OCI list in `$out`.

**Additional context**
I'm honestly not sure this is something we want to do, but I didn't see an issue for this functionality.

I'll continue to investigate ways of building multi-architecture images in Nix. Ideally this would be supported by skopeo, but see containers/skopeo#1136. At worse, I'll create a builder that manually builds the structure and list manifest. /cc @roberth in case you have an idea for this aspect.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.81, NixOS, 20.09.2205.65c9cc79f1d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2205.65c9cc79f1d, nixos-hardware"`
 - channels(terin): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107090
