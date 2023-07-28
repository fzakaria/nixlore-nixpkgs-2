From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Linux
Date: Fri, 28 Jul 2023 13:18:54 +0000
Message-ID: <245874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245874
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I am trying to compile Linux kernel with extra firmware, but in compilation it is failing. I added following extra config in my build kernel.
I have created a repro for this issue, please check the comment section.
```
buildInputs = [ath10k-firmware];
extraConfig = 
''
EXTRA_FIRMWARE "ath10k/QCA6174/hw3.0/board-2.bin ath10k/QCA6174/hw3.0/firmware-6.bin ath10k/QCA988X/hw2.0/board.bin ath10k/QCA988X/hw2.0/firmware-4.bin ath10k/QCA988X/hw2.0/firmware-5.bin regulatory.db regulatory.db.p7s"
EXTRA_FIRMWARE_DIR "${pkgs.ath10k-firmware}/lib/firmware"
''
```
ath10k-firmware is an overlay package. Defined as:
```
{ pkgs, ...}:
with pkgs;
stdenv.mkDerivation rec {
  name = "ath10k-firmware";

  src = fetchFromGitHub {
    owner = "codehub8";
    repo = "tc_firmware";
    rev = "fb4e32afc546a63bfb88b3b8107813f73f7c1d7b";
    sha256 = "sha256-ktKMslFZb57B9U+U5ibrsfGKb4sH2946TPxMGB4NU+o";
  };

  phases = [ "unpackPhase" "installPhase" ];

  installPhase = ''
    mkdir -p $out/lib/firmware
    cp -r ./ath10k $out/lib/firmware/
  '';
  }

```
Without extra firmware it compiles successfully.

### Build log
```
  CC      drivers/pci/setup-bus.o
  CC      net/netfilter/nf_conntrack_proto.o
make[4]: *** No rule to make target '../\/nix/store/jcgnwkgf9gq3y27hhcc60gki7y3gf8p1-ath10k-firmware-riscv64-unknown-linux-gnu/lib/firmware\/\ath10k/QCA6174/hw3.0/board-2.bin', needed by 'drivers/base/firmware_loader/builtin/\ath10k/QCA6174/hw3.0/board-2.bin.gen.o'.  Stop.
make[4]: *** Waiting for unfinished jobs....
  CC      lib/dim/rdma_dim.o
  UPD     drivers/base/firmware_loader/builtin/\ath10k/QCA6174/hw3.0/board-2.bin.gen.S
make[3]: *** [../scripts/Makefile.build:552: drivers/base/firmware_loader/builtin] Error 2
  CC      net/ipv6/addrconf.o
make[2]: *** [../scripts/Makefile.build:552: drivers/base/firmware_loader] Error 2
make[2]: *** Waiting for unfinished jobs....

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.103, NixOS, 23.05 (Stoat), 23.05pre466479.19cf008bb18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245874
