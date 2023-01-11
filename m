From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Wed, 11 Jan 2023 01:22:48 +0000
Message-ID: <208446.c1378117180@nixpkgs.nixlore.dev>
In-Reply-To: <208446@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#issuecomment-1378117180
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo - only the CPU version of xgboost is in CRAN, and I'd like to add support for the GPU version. The two ways that come to mind are to either have r-modules work with non-CRAN libraries like what is built here, or update the xgboost R library to source its binary (xgboost.so) from here.

@trivialfis - would it be possible to add a build option in your R package to use a system xgboost.so binary rather than building internally? Then we could just add pkgs.xgboost as an input to the rPackages.xgboost similar to how other packages source dependencies.
