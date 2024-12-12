From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Thu, 12 Dec 2024 00:19:51 +0000
Message-ID: <197885.c2537470047@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2537470047
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would a general update to a newer version resolve this problem? Maybe updating everything to `6.2.4` or even `6.3.0` would be feasible.

FWIW, I have a [branch](https://github.com/bgamari/nixpkgs/tree/wip/rocm/rocm-6.2.4) where I have tried updating things to 6.2.4. Unfortunately, I am seeing linking failures in the `clang` (specifically `libcxx`) bootstrap that I doubt I will have time to fix in the near-term.

> I was also wondering, there are a lot of PRs from the autoupdater @r-ryantm,

I don't think any of those PRs are viable. Apart from the MRs themselves not building, the auto-updater generally doesn't seem to respect the fact that ROCM components expect to be upgraded in lock-step.
