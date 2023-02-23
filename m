From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Thu, 23 Feb 2023 04:05:41 +0000
Message-ID: <217568.c1441192059@nixpkgs.nixlore.dev>
In-Reply-To: <217568@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#issuecomment-1441192059
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I generally agree but I fear doing so would mask the actual issue

The actual issue is already masked.

There is no `assert` or build failure if you are compiling things during the `installPhase`.  Serializing the `installPhase` isn't an assertion or a check -- it's an annoyance, which we only notice in the really ridiculous cases like openssl.

To unmask the issue would require a PR that causes `cc-wrapper` (and compilers for other languages) to fail during the `installPhase`, and add a `allowCompilationDuringInstallPhase` flag for the cases where upstream deliberately does things like running perl scripts during `make install`.  Then we would have a *real* check for the issue.


> Another unknown is whether this affects r13y (certain parallel builds have done so in the past) which is also why I'd prefer this being off by default.

This is a totally valid concern.  I think the proposal to do a few Hydra runs with this PR before merging it is a very good idea.
