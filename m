From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: disable no-semantic-interposition on darwin
Date: Fri, 09 Jul 2021 13:03:03 +0000
Message-ID: <129669.c877170738@nixpkgs.nixlore.dev>
In-Reply-To: <129669@nixpkgs.nixlore.dev>
References: <129669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129669#issuecomment-877170738
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quoting #macos:nixos.org:
> 
> > @thefloweringash: I had a quick look. it might be a lack of libclang_rt (aka compiler-rt) in the bootstrap tarball
> 
> Can someone familiar with the bootstrap tarballs give that a try?

A little bit more context: I think the bootstrap tools job unintentionally dropped libclang_rt / compiler-rt as part of a clang refactor. There was an earlier PR to include compiler-rt in the bootstrap tools (#94426) which has some discussion. This was then subsumed by the changes for Apple Silicon support (#105026).

The current set of bootstrap tools were generated in the period in nixpkgs where compiler-rt was not present. Earlier tools included it, and tools built from master also now include it. To fix the current python issue, it’s probably enough to update the bootstrap tools.

(Though looking again, the current bootstrap build might include a few too many files with libclang*.a files.)
