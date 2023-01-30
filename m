From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Mon, 30 Jan 2023 03:12:39 +0000
Message-ID: <208446.c1407929154@nixpkgs.nixlore.dev>
In-Reply-To: <208446@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#issuecomment-1407929154
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck. The build fails on the same complaint that data.table isn't available. data.table and the xgboost's other dependencies aren't showing up in R's libPaths, so I think they aren't getting added to R_LIBS_SITE.

In xgboost's case, the trouble isn't a big deal because it only has two or three R library requirements, but it would be nice to solve it more generally. Catboost has a similar custom R library build process outside of CRAN, and I was hoping to work on it next.
