From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Sat, 06 May 2023 09:07:15 +0000
Message-ID: <202526.c1537096596@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1537096596
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nehalem was chosen because the bootstrap gcc is to old to know westmere.

Now that we [have the bootstrap files totally isolated from the built stdenv](https://github.com/NixOS/nixpkgs/pull/209870), we can use one set of `-march=` flags when calling the bootstrap compiler and a different set when calling `xgcc` and `stdenv.cc`.

This is now possible because we never link binaries built by the bootstrap compiler to binaries built by `xgcc` or `stdenv.cc`.  This is actually used and tested: on `powerpc64le` we [made a breaking ABI change](https://github.com/NixOS/nixpkgs/pull/170215) and have not regenerated the bootstrap files.

So, if it is useful to you, you can ignore the bootstrap gcc constraint.
