From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiled binaries segfault on pthread_cancel(3) due to missing libgcc_s.so
Date: Thu, 29 Jun 2023 07:54:19 +0000
Message-ID: <240484.c1612582992@nixpkgs.nixlore.dev>
In-Reply-To: <240484@nixpkgs.nixlore.dev>
References: <240484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240484#issuecomment-1612582992
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example of the problem:

```
$ nix-instantiate . -A pkgsCross.aarch64-multiplatform.glibc.passthru.libgcc
error: attribute 'libgcc' in selection path 'pkgsCross.aarch64-multiplatform.glibc.passthru.libgcc' not found
```
