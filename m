From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: deunify clang/gcc handling of `-B` flag
Date: Wed, 12 Apr 2023 07:08:02 +0000
Message-ID: <225846.c1504775301@nixpkgs.nixlore.dev>
In-Reply-To: <225846@nixpkgs.nixlore.dev>
References: <225846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225846#issuecomment-1504775301
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a rebuild with this.

It definitely fixes `llvmPackages_13.compiler-rt-libc` when applied selectively using `wrapCCWith` to `compiler-rt-libc`.  This PR applies it globally.

I think the big lesson from this issue and #225220 is that the `cc-wrapper` codepath for non-self-bootstrapping compilers had a fair bit of `clang`-specific stuff in it.  This PR and that PR carve out those bits and mark them as being strictly `isClang`-isms.
