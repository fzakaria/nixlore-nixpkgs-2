From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Sat, 31 Dec 2022 03:37:04 +0000
Message-ID: <208446.c1368157655@nixpkgs.nixlore.dev>
In-Reply-To: <208446@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#issuecomment-1368157655
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexvorobiev, @trivialfis - is it feasible to overlay the R build here into the main R packaging system within nix? The cran version there is fine in general, but I didn't see a way to overlay the Cran build to add GPU support. This branch builds and runs. Test with:
```
nix-build -E "with (import $NIXPKGS{}); xgboost.override { rSupport = true; doCheck = false; cudaSupport = true; }"
```
