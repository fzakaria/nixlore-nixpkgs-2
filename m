From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 10:45:12 +0000
Message-ID: <105439.c770760929@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770760929
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was using the default `llvmPackages.stdenv` (clang 7, which was failing with "cannot find libarc-lite.dylib") and just patched the `xcode_locator.m` file to remove using ARC -- so it leaks memory, but it's a short lived process and only used throughout the build of bazel itself, AFAICS.

That's actually a really smart observation! Nice work! I think it's a good idea. 

Does the newer version of Clang come with thread_local support so the `re2` patches are no longer required?
