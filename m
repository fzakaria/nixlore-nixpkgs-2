From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_3: 3.1.7 -> 3.1.9
Date: Thu, 27 Jul 2023 09:54:36 +0000
Message-ID: <239064.c1653286929@nixpkgs.nixlore.dev>
In-Reply-To: <239064@nixpkgs.nixlore.dev>
References: <239064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239064#issuecomment-1653286929
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says b09195fb75ff56a2e7c4747a47c9b048749d4397 `openexr_3: 3.1.7 -> 3.1.9` broke `pkgsi686Linux.openexr_3` on `staging` as:

```
$ 'nix' 'build' '--no-link' 'pkgsi686Linux.openexr_3' '-f.'
...
       > The following tests FAILED:
       >          6 - OpenEXRCore.testCPUIdent (Subprocess aborted)
       >         50 - OpenEXRCore.testDWAACompression (Subprocess aborted)
       >         51 - OpenEXRCore.testDWABCompression (Subprocess aborted)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run 'nix log /nix/store/7b5l581b5zfwj0d1nf0bsy6w4kfc3pmf-openexr-3.1.9.drv'.
```

Upstream fixed it with https://github.com/AcademySoftwareFoundation/openexr/commit/f1d662064fd3e6254578c5b912f81e885843b8f9 but it does not apply directly on top of `3.1.9` due to whitespace changes in asm snippets in previous releases.
