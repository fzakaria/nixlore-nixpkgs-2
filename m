From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Mon, 25 Apr 2022 07:27:08 +0000
Message-ID: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been made possible by #182538.

#### Description of changes

Use IEEE-standard floating point on `powerpc64*` instead of IBM-proprietary formats.

#### Motivation

Standardized floating-point is a good thing.

This PR will fix a lot of package test failures that happen on `powerpc64*` due to nonstandard floating point.

#### Background

The [GCC wiki](https://gcc.gnu.org/wiki/Ieee128PowerPC) has more details on the history here.

Red Hat (i.e. IBM) has [tried](https://fedoraproject.org/wiki/Changes/PPC64LE_Float128_Transition) to do this in each of the last *six* releases, and [finally shipped it](https://bugzilla.redhat.com/show_bug.cgi?id=1649936) in May with Fedora 36.  Apparently [glibc 2.35](https://www.talospace.com/2022/05/fedora-36-released.html#comment-form) fixes the last blocker. 

#### Twice-vendored copies of gnulib are the root of all evil

Copies of `gnulib` are vendored within several packages.  In fact, `gettext` vendors `gnulib` not once, but *twice*.  These copies of `gnulib` must be updated in order to avoid errors like the following when using IEEE `long double` on powerpc64le:

```
gettext>   error: declaration for parameter '__obstack_vprintf_chk' but no such parameter
gettext>   105 | __LDBL_REDIR2_DECL (obstack_vprintf_chk)
```

The root cause of this problem is related to glibc's elaborate scheme for "redirecting" jumps based on which size of `long double` is in use; the scheme is part of glibc's claim that changing the semantics and bit-length of `long double` doesn't count as an ABI change.

The fix has been in `gnulib` for over a year at this point, but many packages have not had a release since then.  Almost all of the projects have upgraded copies of `gnulib` merged into their git repositories.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
  - [x] x86_64-linux: `pkgsCross.powernv.stdenvBootstrapTools`
- [x] Tested compilation of all packages that depend on this change
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170215
base-commit: 9774560c4e2c02adfe98591fe85c32b67b64cc50
