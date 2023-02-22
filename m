From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffe: use pre-CUDNN 8.x
Date: Wed, 22 Feb 2023 02:00:37 +0000
Message-ID: <217330.c1439330832@nixpkgs.nixlore.dev>
In-Reply-To: <217330@nixpkgs.nixlore.dev>
References: <217330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217330#issuecomment-1439330832
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the way I wrote the `if` expression is weird -- CUDA 10.0 and all the prior versions of CUDA work fine because they only support *up to* CUDNN 7.6.5. (That's why we use their default `cudaPackages.cudnn` and don't need to fish around for a different version.)

CUDA 10.1 is special because it's the only release in the 10.x series to be supported by a version of CUDNN 8 (it's supported by CUDNN 8.0.5). So in the special case where we have 10.1, we need to fall back to the older version of CUDNN.
