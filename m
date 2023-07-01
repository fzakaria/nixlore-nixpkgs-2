From: "TomMD" <TomMD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools buildImage's contents (and config) nukes the prior layer's files for linked directories
Date: Sat, 01 Jul 2023 01:24:59 +0000
Message-ID: <240919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240919
X-GitHub-Login: TomMD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

If you use buildImage with a base image (`fromImage`) and define a non-empty contents such as `contents = [ pkgs.gnumake ]`, then the base image's `/bin` or other linked paths will not be available in the final image.

**Steps To Reproduce**

Thread: https://discourse.nixos.org/t/building-on-dockerfile-based-images/29583/10

Consider this file:
```
{ pkgs ? import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/a71e45961e88c8a6dde6287fa1e061f30f8c2fb7.tar.gz") { }
}:

pkgs.dockerTools.buildLayeredImage {
    name = "owner";
    tag = "latest";
    fromImage = pkgs.dockerTools.pullImage {
        imageName = "ubuntu";
        imageDigest = "sha256:83f0c2a8d6f266d687d55b5cb1cb2201148eb7ac449e4202d9646b9083f1cee0";
        sha256 = "sha256-5y6ToMw1UGaLafjaN69YabkjyCX61FT3QxU4mtmXMP0=";
        finalImageName = "ubuntu";
        finalImageTag = "latest";
        os = "linux";
        arch = "x86_64";
    };
    contents = with pkgs ; [ gnumake ];
}
```
Build it an look at the `/bin` directory, which should have > 100 files if it had all the base image (Ubuntu) files:
```
docker load < $(nix-build Dockerfile.nix)  0.89s user 0.21s system 17% cpu 6.164 total
tommd@wr /tmp% docker run --rm -it owner:latest bash
root@f66c66371ee9:/# ls /bin
make
```
Just the one `make` file provided by the pkgs.gnumake contents.  The story is the same if we use `copyToRoot` (see above-linked thread).

**Expected behavior**

The semantics are surprising and quite likely a bug.  Most people seem to expect the extra packages to be linked or copied into the target directories (i.e. `/bin`) and the prior files provided by the base image (ubuntu) to remain available.

**`nix-env --version` output**
```
% nix-env --version
nix-env (Nix) 2.8.1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240919
