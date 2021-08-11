From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.pullImage: errors from skopeo about --src-tls-verify (difficult to repro)
Date: Wed, 11 Aug 2021 15:07:12 +0000
Message-ID: <133515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133515
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On latest unstable, The new version of the skopeo package (1.4.0, introduced in 335f1878009ff226aeea7fca694a31f3df7f35ea) seems to have changed something and now complains about `--src-tls-verify` as used [here](https://github.com/NixOS/nixpkgs/blob/911b8a569cd44d3e3f2e8c39f5e1162506e7941c/pkgs/build-support/docker/default.nix#L114).

### Steps To Reproduce

Build this docker package definition:
```nix
{ pkgs ? import <nixpkgs> { } }:
pkgs.dockerTools.pullImage 
{
    imageName = "alpine";
    imageDigest = pkgs.lib.fakeSha256;
    sha256 = pkgs.lib.fakeSha256;
    finalImageName = "alpine";
    finalImageTag = "latest";
}
```
on latest nixos-unstable (and nixpkgs-unstable) with skopeo 1.4.0, and you get the following error:
```
asf@ferdl:~/Mess/current> nix-build hello-docker.nix
these 2 derivations will be built:
  /nix/store/lwwy307wq35dadjynyjd756cbfijrl0x-docker-image-alpine-latest.tar.drv
  /nix/store/0lvh6c9ya6v6s3hb6mc18wdj5cr234kx-docker-image-hello-docker.tar.gz.drv
building '/nix/store/lwwy307wq35dadjynyjd756cbfijrl0x-docker-image-alpine-latest.tar.drv'...
FATA[0000] unknown flag: --src-tls-verify
error: builder for '/nix/store/lwwy307wq35dadjynyjd756cbfijrl0x-docker-image-alpine-latest.tar.drv' failed with exit code 1;
       last 1 log lines:
       > FATA[0000] unknown flag: --src-tls-verify
       For full logs, run 'nix log /nix/store/lwwy307wq35dadjynyjd756cbfijrl0x-docker-image-alpine-latest.tar.drv'.
error: 1 dependencies of derivation '/nix/store/0lvh6c9ya6v6s3hb6mc18wdj5cr234kx-docker-image-hello-docker.tar.gz.drv' failed to build
```
Weirdly enough *other* definitions with actual SHA256 values (e.g. _some_ definitions emitted from nix-prefetch-docker) do work, whereas others fail with the same message as above.

### Expected behavior

Should not emit that skopeo error

### Screenshots

n/a

### Additional context

n/a

### Notify maintainers

@edwtjo, @zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - nixpkgs: `/nix/store/0j4qxa4l7hf9fy831ryyd678hq6dcl6f-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [skopeo]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133515
