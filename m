From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.numpy: 1.20.3 -> 1.21.1
Date: Thu, 05 Aug 2021 20:41:51 +0000
Message-ID: <132754.c893781581@nixpkgs.nixlore.dev>
In-Reply-To: <132754@nixpkgs.nixlore.dev>
References: <132754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132754#issuecomment-893781581
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure enough if we replace the line https://github.com/numpy/numpy/blob/623bc1fae1d47df24e7f1e29321d0c0ba2771ce0/numpy/core/src/common/simd/avx512/conversion.h#L109 with an `#error ...` declaration it fails there, so it looks like `NPY_HAVE_AVX512BW_MASK` is being set true for clang7 even though it definitely shouldn't be.
