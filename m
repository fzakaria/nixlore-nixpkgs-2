From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: whois (on Darwin)
Date: Wed, 11 Oct 2023 23:21:01 +0000
Message-ID: <260552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260552
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `whois` on darwin on nixos-unstable

### Build log

See https://hydra.nixos.org/build/237625043/nixlog/1

Relevant bit:

```
./utils.h:62:7: error: 'malloc' attribute takes no arguments
void *MALLOC_FREE NONNULL do_nofail(void *ptr, const char *file, const int line)
      ^
./utils.h:20:37: note: expanded from macro 'MALLOC_FREE'
# define MALLOC_FREE __attribute__((malloc(free)))
```

### Additional context

Failing due to https://github.com/NixOS/nixpkgs/pull/259969

Appears to be due to [this upstream change](https://github.com/rfc1036/whois/compare/v5.5.18...v5.5.19#diff-a00a459441a1c86324aacc5bdbb53461d439d2af337849915891aa3dc281936e). Though it’s not clear to me why it appears that `__GNUC__` is defined when using clang.

### Notify maintainers

@fpletz 

### Metadata

Hydra, can replicate locally.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260552
