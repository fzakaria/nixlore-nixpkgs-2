From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building singularity container very slow
Date: Fri, 06 May 2022 17:57:51 +0000
Message-ID: <171551.c1119857020@nixpkgs.nixlore.dev>
In-Reply-To: <171551@nixpkgs.nixlore.dev>
References: <171551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171551#issuecomment-1119857020
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on some further experiments, I enabled extended l2 in the qcow file, still no faster. got the idea from https://www.youtube.com/watch?v=zJetcfDVFNw. Didn't help.

I looked at the file `/nix/store/yizdlakp49n60f62kri1lk70rjgy95ns-qemu-host-cpu-only-6.2.0/bin/qemu-kvm` and I noticed that that the wrapper doesn't seem to actually enable kvm (possibly because I wasn't in the kvm group when I first tried building singularity containers). I added `-enable-kvm` to the `QEMU_OPTS` of `runInLinuxVM` still no change.

```console
chris@TURING:~/documents/tbi_clinical_prediction_project/code/container$ TMPDIR=/mnt/4TB-SSD/chris/.nix-tmp/ nix --cores 4 build --print-build-logs
path '/home/chris/documents/tbi_clinical_prediction_project/code/container' does not contain a 'flake.nix', searching up
warning: Git tree '/home/chris/documents/tbi_clinical_prediction_project' is dirty
singularity-image-test-container.img> Formatting '/nix/store/8a0r3fpkx0h9bbf5hsncvmcqjxahpjp0-singularity-image-test-container.img/disk-image.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=on compression_type=zlib size=42949672960 lazy_refcounts=off refcount_bits=16
singularity-image-test-container.img> cSeaBIOS (version rel-1.15.0-0-g2dd4b9b3f840-prebuilt.qemu.org)
singularity-image-test-container.img> iPXE (http://ipxe.org) 00:03.0 CA00 PCI2.10 PnP PMM+BFF91140+BFEF1140 CA00
singularity-image-test-container.img> Booting from ROM...
singularity-image-test-container.img> Probing EDD (edd=off to disable)... ocloading kernel modules...
singularity-image-test-container.img> [    0.259248] Module has invalid ELF structures
singularity-image-test-container.img> [    0.274746] Module has invalid ELF structures
singularity-image-test-container.img> [    0.277254] Module has invalid ELF structures
singularity-image-test-container.img> [    0.278837] Module has invalid ELF structures
singularity-image-test-container.img> [    0.326114] Module has invalid ELF structures
singularity-image-test-container.img> [    0.327768] Module has invalid ELF structures
singularity-image-test-container.img> [    0.332860] Module has invalid ELF structures
singularity-image-test-container.img> [    0.334861] Module has invalid ELF structures
singularity-image-test-container.img> [    0.336670] Module has invalid ELF structures
singularity-image-test-container.img> [    0.338596] Module has invalid ELF structures
singularity-image-test-container.img> [    0.346266] Module has invalid ELF structures
singularity-image-test-container.img> [    0.348049] Module has invalid ELF structures
singularity-image-test-container.img> [    0.349430] Module has invalid ELF structures
singularity-image-test-container.img> [    0.351276] Module has invalid ELF structures
singularity-image-test-container.img> [    0.352959] Module has invalid ELF structures
singularity-image-test-container.img> [    0.387931] Module has invalid ELF structures
singularity-image-test-container.img> [    0.393880] Module has invalid ELF structures
singularity-image-test-container.img> [    0.399981] Module has invalid ELF structures
singularity-image-test-container.img> [    0.405045] Module has invalid ELF structures
singularity-image-test-container.img> [    0.408280] Module has invalid ELF structures
singularity-image-test-container.img> mounting Nix store...
singularity-image-test-container.img> mounting host's temporary directory...
singularity-image-test-container.img> starting stage 2 (/nix/store/6ziw0dr9gwcs5svd7smkm2i0c9hg69jh-vm-run-stage2)
singularity-image-test-container.img> mke2fs 1.46.5 (30-Dec-2021)
singularity-image-test-container.img> Discarding device blocks: done
singularity-image-test-container.img> Creating filesystem with 10485760 4k blocks and 2621440 inodes
singularity-image-test-container.img> Filesystem UUID: 28a69c82-1fa4-4d32-a8b9-80955184a2e7
singularity-image-test-container.img> Superblock backups stored on blocks:
singularity-image-test-container.img>   32768, 98304, 163840, 229376, 294912, 819200, 884736, 1605632, 2654208,
singularity-image-test-container.img>   4096000, 7962624
singularity-image-test-container.img> Allocating group tables: done
singularity-image-test-container.img> Writing inode tables: done
singularity-image-test-container.img> Creating journal (65536 blocks): done
singularity-image-test-container.img> Writing superblocks and filesystem accounting information: done
```

I'm wondering now if the module has invalid ELF structure could be a problem now.
