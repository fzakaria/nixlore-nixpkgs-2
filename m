From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git: include cvsps in git-cvsimport PATH
Date: Fri, 12 Feb 2021 12:47:19 +0000
Message-ID: <112888.c778175586@nixpkgs.nixlore.dev>
In-Reply-To: <112888@nixpkgs.nixlore.dev>
References: <112888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112888#issuecomment-778175586
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought about adding a cvsSupport option like for Subversion, but it only adds 0.1MB to the closure size, and is only added when perl support is enabled anyway, so it's not worth it.

From the closure size I agree. However, `perlSupport` is unfortunately pretty much always enabled (even for `gitMinimal`) and `cvs` (a dependency of `cvsps`) fails to cross-compile on nixos-unstable:
```
checking for long file names... yes
checking whether printf supports %p... configure: error: cannot run test program while cross compiling
See `config.log' for more details.
builder for '/nix/store/m5z3wy4hjvdsmbw2b07hbhs76ri174nz-cvs-1.12.13-aarch64-unknown-linux-gnu.drv' failed with exit code 1
error: build of '/nix/store/m5z3wy4hjvdsmbw2b07hbhs76ri174nz-cvs-1.12.13-aarch64-unknown-linux-gnu.drv' failed
```

So we'd have to fix that (e.g. `pkgsCross.aarch64-multiplatform.cvsps`) first. Also: Both `cvs` and `cvsps` look pretty unmaintained (in Nixpkgs and upstream; e.g. the cvsps homepage isn't even available anymore). So adding `cvsSupport` might still be a good idea (and would be consistent with `svnSupport`).
