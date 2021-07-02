From: "aspiwack" <aspiwack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildLayeredImage: contents completely replaces /bin
Date: Fri, 02 Jul 2021 16:52:48 +0000
Message-ID: <129007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129007
X-GitHub-Login: aspiwack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
When adding packages in the `contents` attribute of `buildLayeredImage`, the entire `/bin` directory gets overwritten, effectively breaking the starting image if there is one.

## To Reproduce

### Without `contents`

`default.nix`:
```nix
{ pkgs ? import <nixpkgs> {}}:

let
  ubuntu-image = pkgs.dockerTools.pullImage {
    imageName = "ubuntu";
    imageDigest = "sha256:aba80b77e27148d99c034a987e7da3a287ed455390352663418c0f2ed40417fe";
    sha256 = "0yb3gp7v7drhi5d62kq5x4lavphlazjyn784ln6qm7l1i0bv9s2b";
    finalImageName = "ubuntu";
    finalImageTag = "latest";
  };
in
pkgs.dockerTools.streamLayeredImage {
  name = "test";
  tag = "latest";

  fromImage = ubuntu-image;
}
```
Then
```
$ $(nix-build) | docker load
$ docker run -it test bash
# ls /bin
'['             clear_console             faillog     ln                 paste              setterm     umount
 addpart        cmp                       fallocate   locale             pathchk            sg          uname
 apt            comm                      false       locale-check       perl               sh          uncompress
 apt-cache      cp                        fgrep       localedef          perl5.30.0         sha1sum     unexpand
 apt-cdrom      csplit                    fincore     logger             pgrep              sha224sum   uniq
 apt-config     cut                       find        login              pidof              sha256sum   unlink
…
```
### With `contents`
```nix
{ pkgs ? import <nixpkgs> {}}:

let
  ubuntu-image = pkgs.dockerTools.pullImage {
    imageName = "ubuntu";
    imageDigest = "sha256:aba80b77e27148d99c034a987e7da3a287ed455390352663418c0f2ed40417fe";
    sha256 = "0yb3gp7v7drhi5d62kq5x4lavphlazjyn784ln6qm7l1i0bv9s2b";
    finalImageName = "ubuntu";
    finalImageTag = "latest";
  };
in
pkgs.dockerTools.streamLayeredImage {
  name = "test";
  tag = "latest";

  fromImage = ubuntu-image;

  contents = [pkgs.hello];
}
```
Then
```
$ $(nix-build) | docker load
$ docker run -it test bash
# ls /bin
hello
```
## Expected behavior

The `hello` symlink should be added to `/bin` without removing the existing content of the directory.

## Additional context/metadata
```
$ docker --version
Docker version 20.10.7, build f0df350
```
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-18-generic, Ubuntu, 21.04 (Hirsute Hippo)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(aspiwack): `"nixpkgs-21.11pre299378.db6e089456c, home-manager"`
 - nixpkgs: `/home/aspiwack/.nix-defexpr/channels/nixpkgs`
```
@LnL7 @roberth

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- dockerTools.buildLayeredImage
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129007
