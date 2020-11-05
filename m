From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.streamLayeredImage produces wrong system paths
Date: Thu, 05 Nov 2020 20:29:39 +0000
Message-ID: <102962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102962
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The symlink join that `dockerTools.streamLayeredImage` performs produces invalid results sometimes. My working hypthesis is that it goes wrong when an output path contains a symlink which ends up in the Docker image's root. `dockerTools.buildImage` doesn't seem to have that issue.

**To Reproduce**
Given this `image.nix` file:
```nix
{
  pkgs ? import <nixpkgs> { },
  stream
}:

let
  buildImage =
    if stream then
      pkgs.dockerTools.streamLayeredImage
    else
      pkgs.dockerTools.buildImage;
in      
buildImage {
  name = "foo";
  tag = "latest";
  contents = with pkgs; [
    bash
    coreutils
    sudo
  ];
}
```
Run this command line:
```bash
$(nix-build --no-out-link image.nix --arg stream true) | sudo docker load && sudo docker run --rm -it foo bash -c 'set -x; ls -l /sbin; ls -l /sbin/bash; ls -l /nix/store/*-bash-*; ls -l /nix/store/*-sudo-*'
```
Which results in output like this:
```
Creating layer 0 from paths: ['/nix/store/czc3c1apx55s37qx4vadqhn3fhikchxi-libunistring-0.9.10']
Creating layer 1 from paths: ['/nix/store/xim9l8hym4iga6d4azam4m0k0p1nw2rm-libidn2-2.3.0']
Creating layer 2 from paths: ['/nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31']
Creating layer 3 from paths: ['/nix/store/y7i47qjmf10i1ngpnsavv88zjagypycd-attr-2.4.48']
Creating layer 4 from paths: ['/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23']
Creating layer 5 from paths: ['/nix/store/dj6n505iqrk7srn96a27jfp3i0zgwa1l-acl-2.2.53']
Creating layer 6 from paths: ['/nix/store/vran8acwir59772hj4vscr7zribvp7l5-gcc-9.3.0-lib']
Creating layer 7 from paths: ['/nix/store/9sfmwj09ij65qnc8dgv8h56gf12b60nn-zlib-1.2.11']
Creating layer 8 from paths: ['/nix/store/w9wc0d31p4z93cbgxijws03j5s2c4gyf-coreutils-8.31']
Creating layer 9 from paths: ['/nix/store/qnimydn9nfififyx50r5azqdb2d4qg1b-cracklib-2.9.7']
Creating layer 10 from paths: ['/nix/store/2lhwy0idkgn4d6b5a0zpix7ysi1b6hb2-db-4.8.30']
Creating layer 11 from paths: ['/nix/store/aqparl7x8lplxgcw4minvcqv984fq94m-linux-pam-1.3.1']
Creating layer 12 from paths: ['/nix/store/hnb2c5mn88nypxgldxqc608ls7f3yiz9-sudo-1.8.31p1']
Creating the customisation layer...
Adding manifests...
Done.
Loaded image: foo:latest
+ ls -l /sbin
lrwxrwxrwx 1 0 0 3 Jan  1  1980 /sbin -> bin
+ ls -l /sbin/bash
lrwxrwxrwx 1 0 0 65 Jan  1  1980 /sbin/bash -> /nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash
+ ls -l /nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23
total 8
dr-xr-xr-x 2 0 0 4096 Jan  1  1970 bin
dr-xr-xr-x 3 0 0 4096 Jan  1  1970 lib
+ ls -l /nix/store/hnb2c5mn88nypxgldxqc608ls7f3yiz9-sudo-1.8.31p1
total 20
dr-xr-xr-x 2 0 0 4096 Jan  1  1970 bin
dr-xr-xr-x 3 0 0 4096 Jan  1  1970 etc
dr-xr-xr-x 2 0 0 4096 Jan  1  1970 include
dr-xr-xr-x 3 0 0 4096 Jan  1  1970 libexec
lrwxrwxrwx 1 0 0    3 Jan  1  1970 sbin -> bin
dr-xr-xr-x 5 0 0 4096 Jan  1  1970 share
```
As you can see, `/sbin` is a symlink to `bin`. This results in all other packages' bin paths (e.g. `bash` in this case) to also be reachable through `/sbin` and since `/sbin` usually comes first in `PATH`, that one wins. Note that the file listing of the `bash` package's store path doesn't contain `sbin`. The culprit here is the `sudo` package which contains the offending symlink which erroneously gets copied verbatim.

**Expected behavior**
The image's root directory tree should be equivalent to NixOS' `/run/current-system/sw/`, based on the `contents` attribute passed to `streamLayeredImage`. In fact, `buildImage` appears to do it right. The equivalent command line for `buildImage`:
```bash
sudo docker load -i $(nix-build --no-out-link image.nix --arg stream false) && sudo docker run --rm -it foo bash -c 'set -x; ls -l /sbin; ls -l /sbin/bash; ls -l /nix/store/*-bash-*; ls -l /nix/store/*-sudo-*'
```
Results in the following (expected) output:
```
Loaded image: foo:latest
+ ls -l /sbin
total 788
-r-xr-xr-x 1 0 0 295448 Jan  1  1980 cvtsudoers
-r-xr-xr-x 1 0 0 175192 Jan  1  1980 sudo
lrwxrwxrwx 1 0 0      4 Jan  1  1980 sudoedit -> sudo
-r-xr-xr-x 1 0 0  79472 Jan  1  1980 sudoreplay
-r-xr-xr-x 1 0 0 246048 Jan  1  1980 visudo
+ ls -l /sbin/bash
ls: cannot access '/sbin/bash': No such file or directory
+ ls -l /nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23
total 8
dr-xr-xr-x 2 0 0 4096 Jan  1  1980 bin
dr-xr-xr-x 3 0 0 4096 Jan  1  1980 lib
+ ls -l /nix/store/hnb2c5mn88nypxgldxqc608ls7f3yiz9-sudo-1.8.31p1
total 20
dr-xr-xr-x 2 0 0 4096 Jan  1  1980 bin
dr-xr-xr-x 3 0 0 4096 Jan  1  1980 etc
dr-xr-xr-x 2 0 0 4096 Jan  1  1980 include
dr-xr-xr-x 3 0 0 4096 Jan  1  1980 libexec
lrwxrwxrwx 1 0 0    3 Jan  1  1980 sbin -> bin
dr-xr-xr-x 5 0 0 4096 Jan  1  1980 share
```
**Additional context**
I ran into this because PostgreSQL was not able to find its extension directory when run with this doubly indirect symlink via `/sbin/postgres`. This is probably a bug on its end, too.

https://github.com/NixOS/nixpkgs/issues/78732 might be related.

**Notify maintainers**
@utdemir Looks like you're the main author of `streamLayeredImage`, so I'm tagging you :slightly_smiling_face: Nice work by the way!

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.11, NixOS, 21.03.git.84d74ae9c9cM (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `""`
 - nixpkgs: `/nix/nixpkgs`

Maintainer information:
```yaml
attribute: dockerTools.streamLayeredImage
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102962
