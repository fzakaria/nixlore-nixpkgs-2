From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 15 Jan 2024 15:04:56 +0000
Message-ID: <190129.c1892342751@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1892342751
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can still reproduce the failure on x86_64-linux ([log](https://gist.githubusercontent.com/raphaelr/36328bd72f16a4312bca6396769ba23c/raw/6df9cbdbf23ae65b113c51a6c7acd1a5e4c9a658/dotnet-vmr.log)), when rebasing this PR on current master (f17437c384a96be5ea09ac71887219ac88970407). Both on my laptop and on a hetzner VM.

## Analysis from the --keep-failed directory

$ ilasm=source/src/source-build-reference-packages/artifacts/source-build/self/package-cache/runtime.linux-x64.microsoft.netcore.ilasm/8.0.0-rc.2.23479.6/runtimes/linux-x64/native/ilasm

$ file $ilasm
source/src/source-build-reference-packages/artifacts/source-build/self/package-cache/runtime.linux-x64.microsoft.netcore.ilasm/8.0.0-rc.2.23479.6/runtimes/linux-x64/native/ilasm: ELF 64-bit LSB pie executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/p3jshbwxiwifm1py0yq544fmdyy98j8a-glibc-2.38-27/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, BuildID[sha1]=0bd9792722f0e928626c9121247a61693178e680, stripped

$ readelf -d $ilasm
```
Dynamic section at offset 0x177000 contains 35 entries:
  Tag        Type                         Name/Value
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/4zp05qkzh9s3c3k7pp9d36vhiz3x8h9l-gcc-13.2.0-lib/lib:/nix/store/mrzfvc2gjy2mia0k4vrb95f2iff6xcxm-zlib-1.3/lib:/nix/store/v37lrxihswfqgbh5p36c5fs9p6n3znnd-curl-8.4.0/lib:/nix/store/dkmcrqhpyfpwabzzzn69jbavl7cjy8mm-icu4c-73.2/lib:/nix/store/sf5bxn74zjaf48w90y43haszfkdv95gd-libunwind-1.6.2/lib:/nix/store/5iq3f1g321si8d68fr5vncavkv07jr80-util-linux-minimal-2.39.3-lib/lib:/nix/store/l65pk85mh54jd7ixyf2qkq7gw0rsczky-openssl-3.0.12/lib:/nix/store/a4jiagi1nwhpx0zgvas0ymlwq4d7z9xn-lttng-ust-2.12.2/lib]
 0x0000000000000001 (NEEDED)             Shared library: [libdl.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libpthread.so.0]
 0x0000000000000001 (NEEDED)             Shared library: [librt.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [ld-linux-x86-64.so.2]
 0x000000000000001e (FLAGS)              BIND_NOW
 0x000000006ffffffb (FLAGS_1)            Flags: NOW PIE
 0x0000000000000015 (DEBUG)              0x0
 0x0000000000000007 (RELA)               0x2a78
 0x0000000000000008 (RELASZ)             96504 (bytes)
 0x0000000000000009 (RELAENT)            24 (bytes)
 0x000000006ffffff9 (RELACOUNT)          3947
 0x0000000000000017 (JMPREL)             0x1a370
 0x0000000000000002 (PLTRELSZ)           5448 (bytes)
 0x0000000000000003 (PLTGOT)             0x169b98
 0x0000000000000014 (PLTREL)             RELA
 0x0000000000000006 (SYMTAB)             0x6d6000
 0x000000000000000b (SYMENT)             24 (bytes)
 0x0000000000000005 (STRTAB)             0x6d8230
 0x000000000000000a (STRSZ)              3709 (bytes)
 0x000000006ffffef5 (GNU_HASH)           0x1dc8
 0x0000000000000019 (INIT_ARRAY)         0x160cf8
 0x000000000000001b (INIT_ARRAYSZ)       96 (bytes)
 0x000000000000001a (FINI_ARRAY)         0x160ce8
 0x000000000000001c (FINI_ARRAYSZ)       16 (bytes)
 0x000000000000000c (INIT)               0x15ee74
 0x000000000000000d (FINI)               0x15ee90
 0x000000006ffffff0 (VERSYM)             0x1a38
 0x000000006ffffffe (VERNEED)            0x1c24
 0x000000006fffffff (VERNEEDNUM)         7
 0x0000000000000000 (NULL)               0x0
```
$ $ilasm
bash: source/src/source-build-reference-packages/artifacts/source-build/self/package-cache/runtime.linux-x64.microsoft.netcore.ilasm/8.0.0-rc.2.23479.6/runtimes/linux-x64/native/ilasm:

(this makes sense since the file is owned by `nixbld1`, and not my normal user with which i'm digging in the directory created by --keep-failed; but the file is u+x, so this is not a problem during the actual build.)

$ sudo chown raphi:users $ilasm
$ $ilasm
```
Usage: ilasm [Options] <sourcefile> [Options]

Options:
/NOLOGO         Don't type the logo
/QUIET          Don't report assembly progress
/NOAUTOINHERIT  Disable inheriting from System.Object by default
/DLL            Compile to .dll
/EXE            Compile to .exe (default)
/PDB            Create the PDB file without enabling debug info tracking
/APPCONTAINER   Create an AppContainer exe or dll
/DEBUG          Disable JIT optimization, create PDB file, use sequence points from PDB
/DEBUG=IMPL     Disable JIT optimization, create PDB file, use implicit sequence points
/DEBUG=OPT      Enable JIT optimization, create PDB file, use implicit sequence points
/OPTIMIZE       Optimize long instructions to short
/FOLD           Fold the identical method bodies into one
/CLOCK          Measure and report compilation times
/OUTPUT=<targetfile>    Compile to file with specified name
                        (user must provide extension, if any)
/KEY=<keyfile>      Compile with strong signature
                        (<keyfile> contains private key)
/KEY=@<keysource>   Compile with strong signature
                        (<keysource> is the private key source name)
/INCLUDE=<path>     Set path to search for #include'd files
/SUBSYSTEM=<int>    Set Subsystem value in the NT Optional header
/SSVER=<int>.<int>  Set Subsystem version number in the NT Optional header
/FLAGS=<int>        Set CLR ImageFlags value in the CLR header
/ALIGNMENT=<int>    Set FileAlignment value in the NT Optional header
/BASE=<int>     Set ImageBase value in the NT Optional header (max 2GB for 32-bit images)
/STACK=<int>    Set SizeOfStackReserve value in the NT Optional header
/MDV=<version_string>   Set Metadata version string
/MSV=<int>.<int>   Set Metadata stream version (<major>.<minor>)
/PE64           Create a 64bit image (PE32+)
/HIGHENTROPYVA  Set High Entropy Virtual Address capable PE32+ images (default for /APPCONTAINER)
/NOCORSTUB      Suppress generation of CORExeMain stub
/STRIPRELOC     Indicate that no base relocations are needed
/X64            Target processor: 64bit AMD processor
/ARM            Target processor: ARM (AArch32) processor
/ARM64          Target processor: ARM64 (AArch64) processor
/32BITPREFERRED Create a 32BitPreferred image (PE32)

Key may be '-' or '/'
Options are recognized by first 3 characters (except ARM/ARM64)
Default source file extension is .il

Target defaults:
/PE64      => /PE64 /X64
/X64       => /PE64 /X64
/ARM64     => /PE64 /ARM64
```
## breakpointHook

When using [breakpointHook](https://nixos.org/manual/nixpkgs/unstable/index.html#breakpointhook) however, I can successfully execute the failing `build-il.sh` commands manually:
```
[nixbld@localhost:/var/lib/cntr/build]$ ./source/src/source-build-reference-packages/artifacts/source-build/self/src/src/targetPacks/build-il.sh \
        ./source/src/source-build-reference-packages/artifacts/source-build/self/package-cache/runtime.linux-x64.microsoft.netcore.ilasm/8.0.0-rc.2.23479.6/runtimes/linux-x64/native/ \
        ./source/src/source-build-reference-packages/artifacts/source-build/self/src/src/targetPacks/ILsrc/netstandard.library.netframework/2.0.1-servicing-26011-01/build/net461/lib/System.Security.Cryptography.Encoding.il \
        ./source/src/source-build-reference-packages/artifacts/source-build/self/src/artifacts/bin/netstandard.library.netframework.2.0.1-servicing-26011-01/pack/build/net461/lib/System.Security.Cryptography.Encoding.dll

[nixbld@localhost:/var/lib/cntr/build]$ stat ./source/src/source-build-reference-packages/artifacts/source-build/self/src/artifacts/bin/netstandard.library.netframework.2.0.1-servicing-26011-01/pack/build/net461/lib/System.Security.Cryptography.Encoding.dll
  File: ./source/src/source-build-reference-packages/artifacts/source-build/self/src/artifacts/bin/netstandard.library.netframework.2.0.1-servicing-26011-01/pack/build/net461/lib/System.Security.Cryptography.Encoding.dll
  Size: 3072            Blocks: 8          IO Block: 4096   regular file
Device: 0,30    Inode: 20205717    Links: 1
Access: (0644/-rw-r--r--)  Uid: ( 1000/  nixbld)   Gid: (  100/  nixbld)
Access: 2024-01-15 15:01:30.125539193 +0000
Modify: 2024-01-15 15:03:08.643472979 +0000
Change: 2024-01-15 15:03:08.643472979 +0000
 Birth: 2024-01-15 15:01:21.792543860 +0000
```
@ofborg build dotnet8Packages.vmr
