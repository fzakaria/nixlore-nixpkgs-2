From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UEFI targets in nixpkgs infrastructure
Date: Sat, 15 Apr 2023 14:20:36 +0000
Message-ID: <226291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226291
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Read #228374 first and please come interact with us before if you want to know the current state.

### Describe the problem

Currently, nixpkgs cross-compilation infrastructure does not support UEFI targets.

Preliminary work exist in #226145, but trying to build https://github.com/nix-community/lanzaboote as a test (a Rust UEFI binary) showed many "things" to do to support this target correctly.

**WHAT FOLLOWS IS OUTDATED.**

### 1st issue: system triples

NixOS tends to adopt GNU triples, in this case, GCC has no support for producing PE/COFF binaries, therefore, we would prefer to adopt LLVM triples.

The unfortunate thing is that there are **two** candidates: `$qemuArch-unknown-windows-(gnu|msvc)` **or** `$qemuArch-pc-win32-coff`.

Reading `LLVM/Triple.cpp` seems to indicate those are the same:
```
  if (OS == Triple::Win32) {
    Components.resize(4);
    Components[2] = "windows";
    if (Environment == UnknownEnvironment) {
      if (ObjectFormat == UnknownObjectFormat || ObjectFormat == Triple::COFF)
        Components[3] = "msvc";
      else
        Components[3] = getObjectFormatTypeName(ObjectFormat);
    }
```

(todo: except for i686-unknown-windows-gnu?)

### 2nd issue: how to detect UEFI environments

Based on your previous preference, we need to integrate it in `lib/systems/(parse|inspect).nix` to detect a UEFI environment properly and not mix up Windows cross compilation targets.

If you chose `$qemuArch-unknown-windows-(gnu|msvc)` (Rust choice).

UEFI could be defined like this:

```nix
isUefi         = { /* kernel = kernels.windows; replace with none? */ abi = abis.msvc; vendor = vendors.unknown; }; # this may not be restrictive enough? TODO
```

for example.

If you chose the other, you can define it with `abi = abis.coff;` as a hack because COFF is an object file format rather than ABI really.

Also, choosing the latter enable us to discriminate against Apple UEFI, which can be interesting in the future.

### 3rd issue: linkers

UEFI target is necessarily LLVM-only, thus should use `lld`.

Multiple problems:

- `cc-wrapper` does not know how to pass the link arguments to the linker: ok, this can be bypassed by overriding and passing the "unwrapped" wrapped linker (i.e. ld-wrapper).
- `ld-wrapper` does not know how to process `/`-style parameters of Windows stuff, e.g. `/NOLOGO /subsystem:efi_application`, etc. Due to purity enforcement, we misdetect them as impure paths atm.
- `ld-wrapper` prepends hardening flags in front of `-flavor link` (which is the important parameter to enable the Windows parsing apparently?) and breaks the rest of the processing (this could be fixed upstream probably?).
- **Rust**: `cargo-auditable` is enabled on embedded targets (?).

### Misc issues:

- Is UEFI an executable platform using QEMU? If yes, what experience do we want?
- `meta.platforms` for UEFI binaries should be platforms that **supports UEFI**, right?

Many (many many) thanks to @rrbutani and @alyssais who took the time and had the patience to walk me through how to do changes to such parts of nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226291
