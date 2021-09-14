From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fclones: add Darwin support, bump 0.14.0 -> 0.15.0
Date: Tue, 14 Sep 2021 05:29:50 +0000
Message-ID: <137626.c918817085@nixpkgs.nixlore.dev>
In-Reply-To: <137626@nixpkgs.nixlore.dev>
References: <137626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137626#issuecomment-918817085
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The requirement for `udev` may have been removed shortly before the 0.15 release. Rust module `block-utils` [was removed](https://github.com/pkolaczk/fclones/commit/09e2c7790db627c0763df6acffa38ae9de460d37#diff-2e9d962a08321605940b5a657135052fbcef87b5e360662bb527c96d9a615542), and I think that's the only thing that depends on `udev`. But it is still present in the repo's Dockerfile for package generation.

Tests should now pass since [unit tests no longer require creation time metadata](https://github.com/pkolaczk/fclones/commit/9503ad18e81feca5f9b546151298f1829ec1144b). They pass on 0.15 with linux. Can you confirm they pass on darwin and we can re-enable doCheck?

I can check darwin compilation tomorrow. Thank you!
