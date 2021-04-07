From: "silky" <silky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage: runAsRoot can't run when a folder is part of 'contents'
Date: Wed, 07 Apr 2021 11:58:27 +0000
Message-ID: <118722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118722
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When using `runAsRoot` and `contents` and `pkgs.dockerTools.buildImage` I get a failure that I think is unexpected.

**To Reproduce**

Steps to reproduce the behavior:

With the following files:
```
12:48 PM noon φ nix-hacking tree
.
├── default.nix
└── folder
    └── a

1 directory, 2 files
```
and the following `default.nix`:
```
{ pkgs ? import <nixpkgs> {} }:
{
  doom = pkgs.dockerTools.buildImage {
    name = "doomed";
    tag  = "latest";

    contents = [
      ./folder
      pkgs.coreutils
      pkgs.bashInteractive
    ];

    config = {
      Cmd = ["/bin/bash"];
    };

    runAsRoot = ''
      touch doomed
    '';
  };
}
```
I get the following error when building like so: `docker load < $(nix-build default.nix -A doom)`
```
[nix-shell:~/dev/nix-hacking]$ docker load < $(nix-build default.nix -A doom)
these derivations will be built:
  /nix/store/jxw9gr401dxwvzx7vb22dvxjs8gljgxr-doomed-config.json.drv
  /nix/store/pdfnpvz6kw4yym33azgybacxycj93bdl-run-as-root.sh.drv
  /nix/store/5d4pj5wdncas84xw9j42nnvrfdm7w4qw-docker-layer-doomed.drv
  /nix/store/a6adng327kv334kam7whwhgmarflxl7r-docker-layer-doomed.drv
  /nix/store/4587r77vzikbls3fajybr1xjzj3d52my-runtime-deps.drv
  /nix/store/q159lvdck75h12fr429g9ck4kcssbzk5-docker-image-doomed.tar.gz.drv
building '/nix/store/jxw9gr401dxwvzx7vb22dvxjs8gljgxr-doomed-config.json.drv'...
building '/nix/store/pdfnpvz6kw4yym33azgybacxycj93bdl-run-as-root.sh.drv'...
building '/nix/store/5d4pj5wdncas84xw9j42nnvrfdm7w4qw-docker-layer-doomed.drv'...
Formatting '/nix/store/znwzsdb9wj83lfyyvzql0p4yrbhrhzlw-docker-layer-doomed/disk-image.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16
cSeaBIOS (version rel-1.14.0-0-g155821a1990b-prebuilt.qemu.org)


iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+1FF8EEF0+1FEEEEF0 CA00
                                                                               


Booting from ROM...
Probing EDD (edd=off to disable)... ocloading kernel modules...
mounting Nix store...
qemu-system-x86_64: warning: 9p: degraded performance: a reasonable high msize should be chosen on client/guest side (chosen msize is <= 8192). See https://wiki.qemu.org/Documentation/9psetup#msize for details.
mounting host's temporary directory...
starting stage 2 (/nix/store/0c52av8407yassx0i5j3l32a5hzxsz39-vm-run-stage2)
mke2fs 1.45.6 (20-Mar-2020)
Discarding device blocks: done                            
Creating filesystem with 262144 4k blocks and 65536 inodes
Filesystem UUID: 7d4ad4b3-7c2b-459e-95ed-4650a1caa6b6
Superblock backups stored on blocks: 
        32768, 98304, 163840, 229376

Allocating group tables: done                            
Writing inode tables: done                            
Writing superblocks and filesystem accounting information: done

Executing pre-mount steps...
Adding contents...
Adding /home/noon/dev/nix-hacking/folder...
rsync: [sender] change_dir "/home/noon/dev/nix-hacking/folder" failed: No such file or directory (2)
rsync error: some files/attrs were not transferred (see previous errors) (code 23) at main.c(1330) [sender=3.2.3]
[    1.243215] reboot: Power down
builder for '/nix/store/5d4pj5wdncas84xw9j42nnvrfdm7w4qw-docker-layer-doomed.drv' failed with exit code 23
cannot build derivation '/nix/store/a6adng327kv334kam7whwhgmarflxl7r-docker-layer-doomed.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q159lvdck75h12fr429g9ck4kcssbzk5-docker-image-doomed.tar.gz.drv': 1 dependencies couldn't be built
error: build of '/nix/store/q159lvdck75h12fr429g9ck4kcssbzk5-docker-image-doomed.tar.gz.drv' failed
bash: $(nix-build default.nix -A doom): ambiguous redirect
```
Note that everything works fine if I simply don't have the `./folder` as an entry in the list to `contents`.

**Expected behavior**

The build to succeed and to be able to see a 'doomed' file created by the root user!

**Notify maintainers**

Can't find any:
```
nix-repl> pkgs = import <nixpkgs> {}     

nix-repl> pkgs.dockerTools.meta.maintainers
error: attribute 'meta' missing, at (string):1:1
```
But perhaps the `docker` maintainers are good:

- @offlinehacker
- @tailhook
- @vdemeester
- @periklis

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
[nix-shell:~/dev/nix-hacking]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/f9lhc04yjw12r19fqf46113viy26amxq-nix-info
copying path '/nix/store/f9lhc04yjw12r19fqf46113viy26amxq-nix-info' from 'https://cache.nixos.org'...
bash: warning: setlocale: LC_ALL: cannot change locale (en_AU.UTF-8)
/nix/store/p886sbvvzpqpxnb8a60djpp8dir9zfp9-bash-4.4-p23/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_AU.UTF-8)
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.0-48-generic, Ubuntu, 20.10 (Groovy Gorilla)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(noon): `"nixpkgs-21.05pre281282.4cb48cc2562"`
 - nixpkgs: `/home/noon/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: dockerTools
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118722
