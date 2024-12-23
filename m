From: "AngryLoki" <AngryLoki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Mon, 23 Dec 2024 02:43:32 +0000
Message-ID: <197885.c2558795473@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2558795473
X-GitHub-Login: AngryLoki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not seeing a significant improvement in composable_kernel compilation

You are using `-DCMAKE_CXX_COMPILER=hipcc` when building `composable_kernel`, and hipcc adds an extra hidden `-mllvm -amdgpu-early-inline-all=true`, that's why https://github.com/gentoo/gentoo/blob/582df03a0d0cb5e61661f64ee629e8d2d0e9ba6b/dev-util/hipcc/hipcc-6.3.0.ebuild#L73-L75 removes it too. The effect of this flag is **very** noticeable.

As alternative solution, `CMAKE_CXX_COMPILER=clang++` can compile hip code now pretty well without hidden flags (but this is novel).
