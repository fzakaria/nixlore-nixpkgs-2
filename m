From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: earthly: build fails on darwin
Date: Wed, 25 Aug 2021 19:11:46 +0000
Message-ID: <135693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135693
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There seems to be an issue linking with libcrt0, which I think is part of libc. There was a linker flags change in a5bf3427fbd1faeb979fca80da54c51bfbb2948c by @Artturin recently - any guesses what might be wrong?

I'm on an M1 machine, but the build fails with both Intel and ARM `localSystem`.

### Steps To Reproduce

1. `nix-build -A earthly` on Darwin

### Expected behavior

Successful build

### Screenshots

With `localSystem` set to `aarch64-darwin`:

```
github.com/moby/buildkit/session/auth/authprovider
runtime/pprof
net/http/pprof
github.com/earthly/earthly/cmd/earthly
# github.com/earthly/earthly/cmd/earthly
/nix/store/ysgm9yw0rj73d77yp83rwj0wpkhm1p61-go-1.16.7/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
ld: library not found for -lcrt0.o
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/xay90jqnn8vg6cf4yqj3i1a01l5r57j6-earthly-0.5.20.drv' failed with exit code 1
error: build of '/nix/store/xay90jqnn8vg6cf4yqj3i1a01l5r57j6-earthly-0.5.20.drv' failed
```

With `localSystem` set to `x86_64-darwin`:

```
github.com/moby/buildkit/session/auth/authprovider
runtime/pprof
net/http/pprof
github.com/earthly/earthly/cmd/earthly
# github.com/earthly/earthly/cmd/earthly
/nix/store/5psc6givws1ww94hbvr8411mb59nqqy4-go-1.16.7/share/go/pkg/tool/darwin_amd64/link: running clang failed: exit status 1
ld: library not found for -lpthread
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/5cjnn8gr9c130c4ggk2xscqp30y18648-earthly-0.5.20.drv' failed with exit code 1
error: build of '/nix/store/5cjnn8gr9c130c4ggk2xscqp30y18648-earthly-0.5.20.drv' failed
```


### Notify maintainers

@matdsoupe 👋 

### Metadata
 - system: `"aarch64-darwin"`
 - host os: `Darwin 20.6.0, macOS 11.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(steve): `"darwin, nixpkgs-21.11pre310022.14b0f20fa1f"`
 - nixpkgs: `/Users/steve/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - earthly
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/135693
