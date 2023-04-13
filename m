From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.4 -> 1.7.5
Date: Thu, 13 Apr 2023 23:55:04 +0000
Message-ID: <224150.c1507741732@nixpkgs.nixlore.dev>
In-Reply-To: <224150@nixpkgs.nixlore.dev>
References: <224150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224150#issuecomment-1507741732
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @trivialfis - I'll try rolling back the CUDA version as you suggested. I was waiting to see if #220341 resolved the trouble.

Do you see anything wrong with the [cmake flags](https://github.com/NixOS/nixpkgs/pull/224150/files#diff-b7ac84b50b3b6a5e36e9f9755a3d48270b91bce133df83672a277febec51d932R76) I have set? I originally referenced your work in [tests/ci_build/build_r_pkg_with_cuda.sh](https://github.com/dmlc/xgboost/blob/master/tests/ci_build/build_r_pkg_with_cuda.sh#L18). Is that script building inside the [Centos 7 container with R 3.3.0](https://github.com/dmlc/xgboost/blob/master/tests/ci_build/Dockerfile.gpu_build_r_centos7)?

The only combination that's failing in this PR is rLibrary + cudaSupport.
