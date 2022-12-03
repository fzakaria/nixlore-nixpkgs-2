From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchpatch` silently strips binary sections
Date: Sat, 03 Dec 2022 17:07:37 +0000
Message-ID: <204320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204320
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When applying a patch through `fetchpatch` that includes a Git binary hunk, that hunk is silently dropped. This can cause all kinds of funky behaviour, e.g. due to missing test artficacts (e.g. media, der certificates) and is not easily noticable.

The issue stems from the fact that `patchutils` does not deal with that kind of hunk and ideally we don't want to introduce a dependency on `gitMinimal` in `fetchpatch`.

### Steps to reproduce

https://github.com/randombit/botan/commit/c2faa88b0281e5017be72e1c85d0c41f686e1928

```
❯ curl  https://github.com/randombit/botan/commit/c2faa88b0281e5017be72e1c85d0c41f686e1928.patch 2>/dev/null | lsdiff
b/src/tests/data/x509/ocsp/bdr-int.pem
b/src/tests/data/x509/ocsp/bdr-root.pem
b/src/tests/data/x509/ocsp/bdr.pem
a/src/tests/test_x509_path.cpp
```

What is missing after applying patchutils is the hunk for `src/tests/data/x509/ocsp/bdr-int-ocsp-resp.der`.

### Proposed remediation

Simple and stupid:
```
grep -q "GIT binary patch" "$out"  && { echo "Patch includes Git binary hunk, which can't be supported in fetchpatch"; exit 1 }
```

possibly with an escape hatch, to ignore missing binaries.


## Technical details

- 23.05-pre-3056-gfae71ddc73a

cc @vcunat @risicle

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204320
