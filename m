From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.galois: init at 0.0.32
Date: Wed, 10 Aug 2022 21:44:31 +0000
Message-ID: <185879.c1211311873@nixpkgs.nixlore.dev>
In-Reply-To: <185879@nixpkgs.nixlore.dev>
References: <185879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185879#issuecomment-1211311873
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `pytest-xdist` parallelizes pytest tests runs, indeed. Our package automatically provides a hook that sets up pytest to use xdist with `$NIX_BUILD_CORES`. I don't believe galois contains anything racy, like file access, so xdist should be fine. Yes, I recommend it in this case.
