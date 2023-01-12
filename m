From: "trivialfis" <trivialfis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Thu, 12 Jan 2023 00:12:26 +0000
Message-ID: <208446.c1379643892@nixpkgs.nixlore.dev>
In-Reply-To: <208446@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#issuecomment-1379643892
X-GitHub-Login: trivialfis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically it's possible, we just need to figure out how to pass this information through R CMD to autobools, potentially through a build time env. Then we can have autotools to perform library lookup, potentially through the use of pkgconfig, which is supported by xgboost.

However, users of this package might get upset since such build will deviate from other packages on cran. There are many customization to use functions like logging, math functions including gamma, and most importantly the global random engine from the R runtime instead of libc or libstdc++.

It will take lots of work to convert these customization from build time to run time. We do build a GPU version of R package on our CI, but it's quite hacky. Any suggestion is welcomed!
