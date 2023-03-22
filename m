From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elfutils: 0.188 -> 0.189 breaks cgo golang builds
Date: Wed, 22 Mar 2023 12:09:07 +0000
Message-ID: <222528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222528
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After the merge of https://github.com/NixOS/nixpkgs/pull/219426, I'm no longer able to build cgo related projects like https://github.com/kubernetes-sigs/security-profiles-operator

Downgrading elfutils fixes the bug.

### Steps To Reproduce

```
> git clone https://github.com/kubernetes-sigs/security-profiles-operator
> cd security-profiles-operator
> nix-shell -p elfutils zlib zlib.static libbpf_1 libapparmor libselinux glibc.static glibc --run 'make clean all'
rm -rf build
mkdir -p build
go build -trimpath -ldflags '-s -w -linkmode external -extldflags "-static" -X sigs.k8s.io/security-profiles-operator/internal/pkg/version.buildDate='1980-01-01T00:00:00Z' -X sigs.k8s.io/security-profiles-operator/internal/pkg/version.version=0.6.1-dev' -tags 'netgo osusergo seccomp apparmor' -o build/security-profiles-operator ./cmd/security-profiles-operator
# sigs.k8s.io/security-profiles-operator/cmd/security-profiles-operator
/nix/store/nn5yylmx7yr8rzlclhxhq6xx2s6mz7l5-go-1.20.2/share/go/pkg/tool/linux_amd64/link: running gcc failed: exit status 1
/nix/store/nydwzhllkq0a21dny69zdjczh6v275lb-binutils-2.40/bin/ld: /nix/store/vcifxn9jc80cf430nn1g21rwz89d9m2j-elfutils-0.189/lib/libelf.a(elf_compress.o): in function `__libelf_decompress':
(.text+0x60f): undefined reference to `ZSTD_decompress'
/nix/store/nydwzhllkq0a21dny69zdjczh6v275lb-binutils-2.40/bin/ld: (.text+0x617): undefined reference to `ZSTD_isError'
collect2: error: ld returned 1 exit status

make: *** [Makefile:155: build/security-profiles-operator] Error 1
```

The build works with a patched shell containing:

```nix
    (elfutils.overrideAttrs (x: {
      version = "0.188";
      src = fetchurl {
        url = "https://sourceware.org/elfutils/ftp/0.188/elfutils-0.188.tar.bz2";
        sha256 = "sha256-+4sOjQgCAFuaMJxgwdjeMt0pUbVvDDo8tW0hzgFZXf8=";
      };
    }))

```

### Expected behavior

The build does not fail.
### Screenshots
None
### Additional context
None
### Notify maintainers

cc @trofi @NixOS/podman @eelco @r-burns

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222528
