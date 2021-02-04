From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sacc: 1.02 -> 1.03
Date: Thu, 04 Feb 2021 10:40:35 +0000
Message-ID: <111888.c773210120@nixpkgs.nixlore.dev>
In-Reply-To: <111888@nixpkgs.nixlore.dev>
References: <111888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111888#issuecomment-773210120
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to cleanup dwm a bit and was wondering if it was worth moving it to postPatch or maybe moving this one to prePatch

I think I put it into `postPatch` at the time to avoid the `config.mk` fix interfering with custom `patches` I inherit in this package. It could also very well be the other way around: inherited `patches` making the `substituteInPlace` fail.

Not sure what the best™ solution is, but in the case of `dwm` I'd opt for stability: people probably are overriding this package to their liking and know that they can override `postPatch` as much as they like, so moving `prePatch` to `postPatch` could prove problematic for poorly written overrides.
