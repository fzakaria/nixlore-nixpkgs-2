From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable parallel builds by default (at least `enableParallelBuilding = true`)
Date: Sat, 05 Feb 2022 18:21:23 +0000
Message-ID: <142338.c1030674190@nixpkgs.nixlore.dev>
In-Reply-To: <142338@nixpkgs.nixlore.dev>
References: <142338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142338#issuecomment-1030674190
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although it's highly desirable to have parallel builds, not all projects have build logic which supports being built in parallel; so I don't think this can be adopted by default.

Recent example: https://github.com/intel/linux-sgx/pull/784#issuecomment-1019636951

These issues are also very common in the python ecosystem, where pytest-xdist will cause certain assumptions to become invalid.

I've also seen clang and gcc SEGFAULT on builds with cores>32.
