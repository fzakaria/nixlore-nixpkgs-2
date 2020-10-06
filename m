From: "rihardsk" <rihardsk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running a docker image built with nix gives "exec user process caused: no such file or directory"
Date: Tue, 06 Oct 2020 14:30:47 +0000
Message-ID: <99760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99760
X-GitHub-Login: rihardsk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i attempt to run a docker image built with `dockerTools.buildImage` having the `fromImage` attribute set, i get
```
standard_init_linux.go:219: exec user process caused: no such file or directory
```
**To Reproduce**
Build this and load the resulting image
```nix
{ pkgs ? import <nixpkgs> {} }:
let
  ubuntuBase = pkgs.dockerTools.pullImage {
    imageName = "ubuntu";
    imageDigest = "sha256:bc2f7250f69267c9c6b66d7b6a81a54d3878bb85f1ebb5f951c896d13e6ba537";
    sha256 = "0as8lmd50i2bm49gnapqfdbnsjx1x3v3byl9afz76x23hsd51px6";
  };
in
with pkgs;
dockerTools.buildImage {
  name = "docker-repro";
  tag = "latest";
  contents = [
    bash
    # nix  # this also causes the error
  ];
  fromImage = ubuntuBase;
}
```
Then run
```bash
sudo docker run --rm -ti docker-repro bash
```
The error goes away if i remove `bash` (or `nix`) from `contents`, but this is only a repro - i get the same error with a more complex derivation for a project of mine even when `bash` and `nix` aren't present.

**Expected behavior**
I'd expect `sudo docker run --rm -ti docker-repro bash` to drop me into a bash shell inside the container as normal.

**Notify maintainers**
@globin @eonpatapon @utdemir @adisbladis are some of the names `git blame` gives me for `nixpkgs/pkgs/build-support/docker/default.nix`.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.10-arch1-1, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(rihards): `"nixpkgs-21.03pre244772.502845c3e31"`
 - nixpkgs: `/home/rihards/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dockerTools.buildImage
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99760
