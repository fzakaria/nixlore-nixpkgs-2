From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UEFI targets in nixpkgs infrastructure
Date: Thu, 27 Apr 2023 10:02:32 +0000
Message-ID: <226291.c1525342950@nixpkgs.nixlore.dev>
In-Reply-To: <226291@nixpkgs.nixlore.dev>
References: <226291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226291#issuecomment-1525342950
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann should weigh in on this.

> GCC has no support for producing PE/COFF binaries

Mingw and binutils have produced PE and COFF binaries since before EFI existed.

> UEFI target is necessarily LLVM-only

Er, no...  https://wiki.osdev.org/GNU-EFI

```
$ /nix/store/ayj17jhbiqc1k043ld3nnb3xqs0p22sl-gnu-config-2023-01-21/config.sub x86_64-w64-mingw32
x86_64-w64-mingw32
```

^ That's the triple you want ^

The most distinctive thing about UEFI, from a "linker's point of view" is that it has its own calling convention (ABI).  Indeed, when Linux prostrates itself to venerate the firmware, it assumes the [`EfiApi` calling convention](https://wiki.osdev.org/Using_UEFI_Runtime_Services_in_your_Kernel).

So the best way to do this is to create an ABI for UEFI within `lib/systems/`:

```
isUefi         = { abi = abis.uefi; kernel = kernels.none; };
```

> `$qemuArch-unknown-windows-(gnu|msvc)`

Nitpick: I'm not sure why `$qemuArch` is here; I think you mean `hostPlatform.parsed.cpu.name`.  So far none of the places where they disagree support UEFI, but still.  `qemuArch` exists because qemu decides its own names for each cpu, and doesn't always decide the same way nixpkgs does.


> `meta.platforms` for UEFI binaries should be platforms that **supports UEFI**, right?

```
meta = {
  platforms = lib.systems.inspect.patterns.isUefi;
}
```
