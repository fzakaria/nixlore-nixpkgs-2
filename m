From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MKL: 2021.1.1 -> 2023.0.0
Date: Sat, 21 Jan 2023 06:59:19 +0000
Message-ID: <211030.c1399195029@nixpkgs.nixlore.dev>
In-Reply-To: <211030@nixpkgs.nixlore.dev>
References: <211030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211030#issuecomment-1399195029
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk - is [your patch](https://danieldk.eu/Posts/2020-08-31-MKL-Zen.html) for AMD systems still applicable in the latest MKL? Is it worth adding an option in a separate PR?

MKL now has Zen gemm kernels. Last time I checked, they were a bit slower than the AVX2 kernels, so it was still worthwhile to do the workaround. Though I think it is best to do the workaround in downstream software. E.g.:

https://github.com/tensordot/syntaxdot/blob/ad43cd030fe7f810c1c88a8bacde9310a821b8b4/syntaxdot-cli/src/util.rs#L28
