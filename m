From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hugo 0.96.0 build breaks under darwin x86
Date: Wed, 20 Apr 2022 19:37:55 +0000
Message-ID: <169478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169478
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing hugo 0.96.0 under darwin results in an error.
The last version wasn't broken.
```
error: builder for '/nix/store/kdkfj0l9pc17yy876xdr1lqkn6sprlja-hugo-0.96.0.drv' failed with exit code 1;
       last 10 log lines:
       > github.com/gohugoio/hugo
       > # github.com/gohugoio/hugo
       > /nix/store/ska85j344wk3a1mbabsr104085lwl0ri-go-1.18.1/share/go/pkg/tool/darwin_amd64/link: running clang++ failed: exit status 1
       > Undefined symbols for architecture x86_64:
       >   "_SecTrustEvaluateWithError", referenced from:
       >       _crypto/x509/internal/macos.x509_SecTrustEvaluateWithError_trampoline.abi0 in go.o
       >   "_utimensat", referenced from:
       >       _syscall.libc_utimensat_trampoline.abi0 in go.o
       > ld: symbol(s) not found for architecture x86_64
       > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       For full logs, run 'nix log /nix/store/kdkfj0l9pc17yy876xdr1lqkn6sprlja-hugo-0.96.0.drv'.
error: 1 dependencies of derivation '/nix/store/y74ryb2b2nvsw9y3llbw3d1q7czqkfpc-nix-shell-env.drv' failed to build

```
try: nix-env -iA nixpkgs.hugo

### Additional context
Full log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/gxnpywgvgzvyzmfw4dp3vrdp3kla5kvn-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./.
go: downloading github.com/fsnotify/fsnotify v1.5.1
go: downloading github.com/bep/debounce v1.2.0
go: downloading github.com/alecthomas/chroma v0.10.0

...

github.com/gohugoio/hugo/commands
github.com/gohugoio/hugo
# github.com/gohugoio/hugo
/nix/store/ska85j344wk3a1mbabsr104085lwl0ri-go-1.18.1/share/go/pkg/tool/darwin_amd64/link: running clang++ failed: exit status 1
Undefined symbols for architecture x86_64:
  "_SecTrustEvaluateWithError", referenced from:
      _crypto/x509/internal/macos.x509_SecTrustEvaluateWithError_trampoline.abi0 in go.o
  "_utimensat", referenced from:
      _syscall.libc_utimensat_trampoline.abi0 in go.o
ld: symbol(s) not found for architecture x86_64
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)

```
### Notify maintainers

The last PR https://github.com/NixOS/nixpkgs/pull/168184 seems to introduce the breaking changes @DeeUnderscore
@schneefux @Br1ght0ne @Frostman

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(lockejan): `"home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/Users/lockejan/.nix-defexpr/channels/nixpkgs

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169478
