From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: fix cross, enable ppc64le
Date: Sun, 04 Oct 2020 22:33:00 +0000
Message-ID: <99511.c703325415@nixpkgs.nixlore.dev>
In-Reply-To: <99511@nixpkgs.nixlore.dev>
References: <99511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99511#issuecomment-703325415
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see the problem: that compiler isn't runnable at build time.

You want `pkgsBuildTarget.targetPackages.stdenv.cc`; the idea is that the `targetPackages` and `stdenv` cancel out, so one is left with something like `pkgsBuildTarget.clang`, as desired.
