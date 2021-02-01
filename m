From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 10:34:07 +0000
Message-ID: <105439.c770754166@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770754166
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: I got it to build on darwin. See https://github.com/avdv/nixpkgs/runs/1805658321?check_suite_focus=true

I was using the default `llvmPackages.stdenv` (clang 7, which was failing with "cannot find libarc-lite.dylib") and just patched the `xcode_locator.m` file to remove using ARC -- so it leaks memory, but it's a short lived process and only used throughout the build of bazel itself, AFAICS.

https://github.com/avdv/nixpkgs/blob/ibazel-debug-2/pkgs/development/tools/build-managers/bazel/bazel_3/no-arc.patch

Thoughts?
