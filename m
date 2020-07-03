From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.transformers: 2.2.1 -> 3.0.1
Date: Fri, 03 Jul 2020 05:04:08 +0000
Message-ID: <91915.c653349544@nixpkgs.nixlore.dev>
In-Reply-To: <91915@nixpkgs.nixlore.dev>
References: <91915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91915#issuecomment-653349544
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [x]  tested via pytest & trivially w/ transformer-cli (same issue with python37Packages.transformers-cli as before, maybe re-test with that command & python37Packges.transformers in your test, vs python3Packages.transformers).

Ah, I see the problem you are running into. If you run `nix-review`, the Python 3.8 modules end up in `PYTHONPATH`. Try to run `nix-review` as follows: `nix-review pr 91915 -p python37Packages.transformers`

Then `transformers-cli` should run as expected.
