From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm_11: build from git
Date: Wed, 14 Apr 2021 13:20:41 +0000
Message-ID: <114828.c819513045@nixpkgs.nixlore.dev>
In-Reply-To: <114828@nixpkgs.nixlore.dev>
References: <114828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114828#issuecomment-819513045
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>shall i hold my breath for an llvmPackages_git? :)

Likely not, we're unfortunately lacking LLVM maintainers. It would certainly be nice though.

>  it would be very helpful for us if there were new hydra builds of llvm HEAD every couple of weeks.

An additional issue is to decide when to update `llvmPackages_git`. The best solution that I know of would be to automate this and base it on the version Chromium Dev is currently using:
> Chromium ships a prebuilt clang binary. It's just upstream clang built at a known-good revision that we bump every two weeks or so. (Source: https://chromium.googlesource.com/chromium/src/+/master/docs/clang.md)

That way it would be clear when and to which revision to update LLVM and that revision should already be well tested (known-good).

See https://github.com/NixOS/nixpkgs/pull/101786/files#diff-8f208f3301c344e2c9bc9020c2b20c6585c642e8a9601a25669b2998da1c1247R43 for an example to extract this information and there are regular Chromium Dev releases: https://chromiumdash.appspot.com/releases?platform=Linux

I guess I could even get `llvmPackages_git` going based on `llvmPackages_12` but we"d really need someone to actually maintain it (i.e. regularly update it, fix build failures/regressions, keep the Nix expressions maintained, etc.).
