From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator may cause crashes
Date: Sun, 15 Nov 2020 23:00:55 +0000
Message-ID: <100799.c727652658@nixpkgs.nixlore.dev>
In-Reply-To: <100799@nixpkgs.nixlore.dev>
References: <100799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100799#issuecomment-727652658
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a report: both `bash` and `tailscaled` (from pkg `tailscale`) pulled from unstable segfault on a 20.09 hardened NixOS. Setting `environment.memoryAllocator.provider = "libc"` (undoing the use of `scudo`) fixes it. This occurs on an Intel system, a `Intel(R) Xeon(R) Gold 6140 CPU @ 2.30GHz` DigitalOcean VM. CPUID reports support for `fma`, but from googling that seems to be FMA3, with FMA4 not supported.
