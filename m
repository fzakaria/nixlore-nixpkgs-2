From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building singularity container very slow
Date: Wed, 04 May 2022 16:27:35 +0000
Message-ID: <171551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171551
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to generate a large singularity container (~10G of contents) and it's taking >1hr to generate the image. I have both my nix store and tmpdir set to fast ssd. Monitoring the progress is a challenge because after the `Writing superblocks and filesystem accounting information: done` message from qemu there is no output while the vm hard disk is set up.

The command that's taking forever is https://github.com/NixOS/nixpkgs/blob/777a4ba508c9500d85f4e6b2d98d15a9da1a01a3/pkgs/build-support/singularity-tools/default.nix#L61, it takes over an hour and produces no output.
```
mkfs -t ext3 -b 4096 /dev/${vmTools.hd}
```
Monitoring progress is very challenging, because from the view of the host system, the qcow2 file mounted there is deleted. I was able to crudely get progress my finding the pid and fd with
```
lsof 2>/dev/null | grep qcow
```
the qcow file will be there and listed as `(deleted)`, the size can then be checked with
```
(cp /proc/<pid>/fd/<fd> test.qc; du -sh test.qc; rm test.qc)
```
doing that shows the file growing by tens or hundreds of megs a minute.

I tried tweaking the mkfs command by disabling trim with `-o nodiscard`, switching to ext4, playing with qemu arguments all with no success.

### Steps To Reproduce

I'm building the container using `nix build` with a flake
```
{ pkgs, contents }:

with pkgs;
with pkgs.singularity-tools;

buildImage {
  name = "test-container";
  runScript = "#!${stdenv.shell}\nexec /bin/sh $@";
  runAsRoot = ''
     #!${stdenv.shell}
     ${dockerTools.shadowSetup}
  '';

  inherit contents;
  diskSize = 1024*20;
  memSize = 1024*8;
}
```
this builds the container using a VM with a 20G hard drive.

### Expected behavior

I would expect `mkfs`, especially with `-o nodiscard` to run in several minutes on my ssd, instead it runs for hours.

### Notify maintainers

@jbedo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info
copying path '/nix/store/q124axggd6wl6fh9508sxgkknkifrl0z-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-169-generic, Ubuntu, 18.04.6 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(chris): `"nixpkgs"`
 - nixpkgs: `/home/chris/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171551
