From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Sat, 07 Jan 2023 08:39:06 +0000
Message-ID: <207135.c1374416961@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1374416961
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> upgrade to GCC 12 by default which might cause the bootstrap to need to be re-updated

Highly unlikely.  This problem was caused by a major architectural change that ARM made in ARMv8.1.  See [`-moutline-atomics`](https://gcc.gnu.org/onlinedocs/gcc/AArch64-Options.html).

The references to `libgcc_s` are a result of providing backward compatibility for ARMv8.0 processors (ie most stuff that isn't in Amazon's data centers).  This was handled similarly to the way soft-float libraries allow backward compatibility for chips without FPUs.

This is a once-a-decade type of change.
