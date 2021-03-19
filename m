From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-blis: 2.2 -> 3.0
Date: Fri, 19 Mar 2021 10:54:16 +0000
Message-ID: <116499.c802738592@nixpkgs.nixlore.dev>
In-Reply-To: <116499@nixpkgs.nixlore.dev>
References: <116499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116499#issuecomment-802738592
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tried both locally on a i7-4790 and a remote builder which I don't have the information about simd.

Thanks for the info. This seems to be a bug in the generic `gemmt` kernel, which your machine falls back to because it does not have an AMD Zen CPU. However, I don't think it should be relevant for this package. This is AMD's blis fork updated for AMD Zen CPUs, there is really no point in running it on non-AMD CPUs (MKL would be the far superior choice, followed by OpenBLAS and upstream BLIS). On Zen CPUs a Zen-optimized kernel is used which passes the tests.

My only concern is that this could fail on Intel and pre-Zen Hydra nodes. So, one option would be to disable tests. (This is yet another example where we need to be able to select Hydra build machines based on machine properties.) We could also leave the tests in and accept Hydra failure. This is a leaf package that Zen users can use through the BLAS alternatives mechanism and it is not very expensive to build.
