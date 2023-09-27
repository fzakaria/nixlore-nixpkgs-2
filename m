From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Wed, 27 Sep 2023 16:06:58 +0000
Message-ID: <225904.c1737690891@nixpkgs.nixlore.dev>
In-Reply-To: <225904@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#issuecomment-1737690891
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, I'll test it tomorrow. Would it be possible to add the `useXsimd` argument again, though? That keeps the package usable on ARM, and it can default to `true` in other cases.

Great idea! Done. I did not use introduce a `useXsimd` argument, but I simply hardcoded this logic using `null` as a buildInput. It should also be tested that if xsimd is found then cmake picks it up automatically, and no cmake flag is needed...
