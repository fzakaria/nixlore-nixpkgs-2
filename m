From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix impurities for Zig compiler and Zig outputs
Date: Sat, 04 Feb 2023 02:57:55 +0000
Message-ID: <214440.c1416642164@nixpkgs.nixlore.dev>
In-Reply-To: <214440@nixpkgs.nixlore.dev>
References: <214440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214440#issuecomment-1416642164
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> to me the explicit uses of `-Dcpu=baseline` look like the right tool for the job. Is there some reason this solution is unsatisfactory?

In my opinion, it shouldn't be the job of every package to make the toolchain deterministic. Nix' toolchains should be deterministic by default.

For example, Nix' C compiler wrapper scripts try hard to make the C compiler deterministic, going as far as to strip out `-march=native` options in build scripts automatically:
https://github.com/NixOS/nixpkgs/blob/b407ed671e416c7f39a72d731226d1d2642e965c/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L108

I don't know what the policy for Nixpkgs is, but I am following the lead of how the C toolchain seems to work.
