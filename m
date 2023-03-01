From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 06:56:38 +0000
Message-ID: <217585.c1449447573@nixpkgs.nixlore.dev>
In-Reply-To: <217585@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#issuecomment-1449447573
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build of both packages work now on i686-linux.

A note on `i686-linux`: hydra does not run `i686-linux` builds. Thus many unrelated failures are expected.

What hydra usually runs instead is a small subset of it as `wine` dependency via `pkgsi686Linux.*` namespace. Thus package name that targets `i686` is normally `pkgsi686Linux.tbb_2021_8` and `pkgsi686Linux.tbb`. They are identical to `i686-linux`, but they don't imply that you run it on a `i686-linux` system (I'm pretty sure your host is running a 64-bit `x86_64` kernel and not a 32-bit `i686` one).
