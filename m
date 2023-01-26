From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsBuildBuild.pkgsi686Linux in pkgsCross is build for cross platform
Date: Thu, 26 Jan 2023 10:48:47 +0000
Message-ID: <212494.c1404833636@nixpkgs.nixlore.dev>
In-Reply-To: <212494@nixpkgs.nixlore.dev>
References: <212494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212494#issuecomment-1404833636
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that having `armv7l` there is not actually something completely invalid, but rather just strange and non-intuitive.  I thought that the following chain is true but no (I am ignoring target there for simplicity)..:

```
legacyPackages.x86_64-linux
-> build: x86_64-linux, host: x86_64-linux
legacyPackages.x86_64-linux.pkgsi686Linux
-> build: i686-linux, host: i686-linux
legacyPackages.x86_64-linux.pkgsCross.armv7l-hf-multiplatform
-> build: x86_64-linux, host: i686-linux
legacyPackages.x86_64-linux.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild
-> build: x86_64-linux, host: x86_64-linux
legacyPackages.x86_64-linux.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild.pkgsi686Linux
-> build: i686-linux, host: i686-linux
```

This would make sense to me but no... It turns out it is instead:

```
legacyPackages.x86_64-linux.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild.pkgsi686Linux
-> build: i686-linux, host: armv7l-linux
legacyPackages.x86_64-linux.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild.pkgsi686Linux.buildPackages
-> build: i686-linux, host: i686-linux
```

What makes it confusing is that this is the same package set, but it doesn't feel like it should be:

```
legacyPackages.x86_64-linux.pkgsCross.armv7l-hf-multiplatform.pkgsBuildBuild.pkgsi686Linux
legacyPackages.x86_64-linux.pkgsCross.armv7l-hf-multiplatform.pkgsBuildHost.pkgsi686Linux
```

The core issue is then probably that `glibc_multi` should not be possible to be built when the host is not `i686` as it results in `gcc_multi` build failure.

It might also be desirable to resolve the confusion I fell into here.
