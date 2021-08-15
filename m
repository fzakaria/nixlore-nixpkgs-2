From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plv8 fails to build
Date: Sun, 15 Aug 2021 12:55:37 +0000
Message-ID: <134190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134190
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The v8 derivation used by plv8 fails to link:

```
[1013/1112] LINK ./mksnapshotampstampp[K[KK.oter.o[K
FAILED: mksnapshot 
python "../../build/toolchain/gcc_link_wrapper.py" --output="./mksnapshot" -- g++ -pie -Wl,--fatal-warnings -fPIC -Wl,-z,noexecstack -Wl,-z,now -Wl,-z,relro -Wl,-z,defs -Wl,--no-as-needed -lpthread -Wl,--as-needed -fuse-ld=gold -B../../third_party/binutils/Linux_x64/Release/bin -m64 -Wl,-rpath-link=. -Wl,--disable-new-dtags -Wl,-rpath=\$ORIGIN/. -Wl,-rpath-link=. -Wl,-O1 -Wl,--gc-sections -o "./mksnapshot" -Wl,--start-group @"./mksnapshot.rsp" ./libv8_libbase.so ./libv8_libplatform.so ./libicui18n.so ./libicuuc.so -Wl,--end-group   -ldl -lpthread -lrt 
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: warning: /nix/store/cvr0kjg2q7z2wwhjblx6c73rv422k8cm-glibc-2.33-47/lib/Scrt1.o: unknown program property type 0xc0008002 in .note.gnu.property section
/nix/store/hy3lz2vfv9qq2v5jz9nzlx6mmiaq79rj-binutils-2.35.1/bin/ld.gold: error: treating warnings as errors
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.
```

### Steps To Reproduce
1. `nix-build -A postgresqlPackages.plv8`


### Notify maintainers
cc @volth @marsam 

### Metadata
Using 6fc5211eddddc02c50ca7f98d6cc377726417fa9.

Hydra job: https://hydra.nixos.org/job/nixpkgs/trunk/postgresqlPackages.plv8.x86_64-linux

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: postgresqlPackages.plv8
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134190
