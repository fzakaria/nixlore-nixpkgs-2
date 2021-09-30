From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13: Fix the build on AArch64
Date: Thu, 30 Sep 2021 03:24:55 +0000
Message-ID: <136574.c930749251@nixpkgs.nixlore.dev>
In-Reply-To: <136574@nixpkgs.nixlore.dev>
References: <136574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136574#issuecomment-930749251
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've debugged this with @BBBSnowball for a few more hours. `-mno-outline-atomics` only masks the underlying issue; the actual issue is that `glibc` contains a `libgcc` from the bootstrap tools (which is a GCC 8.3), which doesn't have the relevant helpers. I'm surprised this hasn't caused more problems.

The issue for the problem is https://github.com/NixOS/nixpkgs/issues/36947.
