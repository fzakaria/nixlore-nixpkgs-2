From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"docutils:_0.19_=E2=86=92_0.20.1"?=
Date: Wed, 16 Aug 2023 09:05:22 +0000
Message-ID: <249446.c1680235725@nixpkgs.nixlore.dev>
In-Reply-To: <249446@nixpkgs.nixlore.dev>
References: <249446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249446#issuecomment-1680235725
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But we would be stepping backwards to from a stable version to one that isn’t supported.

I'm very sorry about this, but the only two ways forward I see are either reverting this or updating sphinx. Used as a library, we need to choose one version of docutils, and we cannot break sphinx; it's at least part of the darwin stdenv bootstrap (it's needed to build LLVM's manpages).

I haven't looked into all of the options for fixing sphinx (except that [updating it](https://github.com/NixOS/nixpkgs/pull/244625) is not trivial). However, if we can resolve that we should be able to try updating docutils again.
