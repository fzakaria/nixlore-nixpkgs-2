From: "AngryLoki" <AngryLoki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Fri, 20 Dec 2024 03:53:06 +0000
Message-ID: <197885.c2556234062@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2556234062
X-GitHub-Login: AngryLoki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova , regarding memory/time consumption you may want to disable `-amdgpu-early-inline-all=true` in [composable-kernel](https://github.com/gentoo/gentoo/blob/582df03a0d0cb5e61661f64ee629e8d2d0e9ba6b/sci-libs/composable-kernel/files/composable-kernel-6.3.0-no-inline-all.patch) and [hipcc](https://github.com/gentoo/gentoo/blob/582df03a0d0cb5e61661f64ee629e8d2d0e9ba6b/dev-util/hipcc/hipcc-6.3.0.ebuild#L73-L75), the compilation time is unbearable for mortals. See https://github.com/llvm/llvm-project/issues/86332 for the rationale.
Overall I'm searching for solution for this question too. LLVM 19 added new targets like [gfx9-generic](https://llvm.org/docs/AMDGPUUsage.html#generic-processor-versioning:~:text=Target%20Restrictions-,gfx9%2Dgeneric,-amdgcn) so there are 6 targets at most, but even then it is still too much.
