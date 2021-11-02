From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: unstable-2020-11-13 -> unstable-2021-10-28
Date: Tue, 02 Nov 2021 08:26:45 +0000
Message-ID: <143749.c957203124@nixpkgs.nixlore.dev>
In-Reply-To: <143749@nixpkgs.nixlore.dev>
References: <143749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143749#issuecomment-957203124
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I right or wrong in removing __GL_THREADED_OPTIMIZATIONS?

You are! See https://github.com/PCSX2/pcsx2/pull/4693


>     * I wanted to also remove DISABLE_ADVANCE_SIMD=TRUE, but without it Cmake complains that my CPU doesn't support SSE 4.1

You can add `-DARCH_FLAG="-march=native -msse4 -msse4.1"`, although this should be already set in the cmake, it might get overridden. PCSX2 requires at least SSE4.1 nowadays, so this won't make the packaging run on less machines than it could. A runtime toggle is also planned for AVX2 optimisations, but for now is a compile time build, which you can enable with `-mavx -mavx2 -mbmi -mbmi2`. Upstream will eventually move to a unique binary build system, so we shouldn't have to build it for avx, although in the meantime those optimisations will be disabled.
