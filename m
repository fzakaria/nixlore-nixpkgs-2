From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: edk2 (cross-compilation from x86_64 to aarch64)
Date: Mon, 24 Jul 2023 14:32:32 +0000
Message-ID: <245188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245188
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pkgsCross.aarch64-multiplatform.edk2

### Build log

Full log here: https://gist.github.com/mikatammi/c878aa580521f4ce0447486df758206f

Few last lines:
```
aarch64-unknown-linux-gnu-gcc -o ../bin/GenFw  GenFw.o ElfConvert.o Elf32Convert.o Elf64Convert.o -L../libs -lCommon -luuid
/nix/store/a0cl8qcfhsidgdxx371inwlg0m885zys-aarch64-unknown-linux-gnu-binutils-2.40/bin/aarch64-unknown-linux-gnu-ld: cannot find -luuid: No such file or directory
collect2: error: ld returned 1 exit status
make[2]: *** [../Makefiles/app.makefile:18: ../bin/GenFw] Error 1
make[2]: Leaving directory '/build/source/BaseTools/Source/C/GenFw'
make[1]: *** [GNUmakefile:79: GenFw] Error 2
aarch64-unknown-linux-gnu-gcc -o ../bin/LzmaCompress  LzmaCompress.o Sdk/C/Alloc.o Sdk/C/LzFind.o Sdk/C/LzmaDec.o Sdk/C/LzmaEnc.o Sdk/C/7zFile.o Sdk/C/7zStream.o Sdk/C/Bra86.o -L../libs -lCommon
make[2]: Leaving directory '/build/source/BaseTools/Source/C/LzmaCompress'
aarch64-unknown-linux-gnu-g++ -o ../bin/VfrCompile  AParser.o DLexerBase.o ATokenBuffer.o EfiVfrParser.o VfrLexer.o VfrSyntax.o VfrFormPkg.o VfrError.o VfrUtilityLib.o VfrCompiler.o -L../libs -lCommon
make[2]: Leaving directory '/build/source/BaseTools/Source/C/VfrCompile'
aarch64-unknown-linux-gnu-gcc -o ../bin/BrotliCompress  BrotliCompress.o brotli/c/common/platform.o brotli/c/common/shared_dictionary.o brotli/c/common/constants.o brotli/c/common/context.o brotli/c/enc/command.o brotli/c/enc/compound_dictionary.o brotli/c/enc/fast_log.o brotli/c/common/dictionary.o brotli/c/common/transform.o brotli/c/dec/bit_reader.o brotli/c/dec/decode.o brotli/c/dec/huffman.o brotli/c/dec/state.o brotli/c/enc/backward_references.o brotli/c/enc/backward_references_hq.o brotli/c/enc/bit_cost.o brotli/c/enc/block_splitter.o brotli/c/enc/brotli_bit_stream.o brotli/c/enc/cluster.o brotli/c/enc/compress_fragment.o brotli/c/enc/compress_fragment_two_pass.o brotli/c/enc/dictionary_hash.o brotli/c/enc/encode.o brotli/c/enc/encoder_dict.o brotli/c/enc/entropy_encode.o brotli/c/enc/histogram.o brotli/c/enc/literal_cost.o brotli/c/enc/memory.o brotli/c/enc/metablock.o brotli/c/enc/static_dict.o brotli/c/enc/utf8_util.o -L../libs -lm
make[2]: Leaving directory '/build/source/BaseTools/Source/C/BrotliCompress'
make[1]: Leaving directory '/build/source/BaseTools/Source/C'
make: *** [GNUmakefile:19: Source/C] Error 2
make: Leaving directory '/build/source/BaseTools'
```

### Additional context

EDK2 package was updated in nixpkgs, and after that cross-compilation from x86_64 to aarch64 stopped working.

The issue appeared in latest update commit: https://github.com/NixOS/nixpkgs/commit/2edeba8e6ca61315478ab265221cd4c4dcebe95b

### Notify maintainers

The package has no maintainers set in meta.

The breaking change was introduced by: @Luflosi 

I see cross-compilation fixes have been made previously by: @symphorien

Other contributors who have contributed over the past year, I got from `git blame` and `git log`:
@RaitoBezarius @Artturin @alyssais @adamcstephens  @reckenrode "Sandro Jäckel" and @whentze 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.05 (Stoat), 23.05.1532.aed4b19d312`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245188
