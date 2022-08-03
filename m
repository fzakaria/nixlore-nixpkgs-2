From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.jax` build failure on x86_64-linux as of `7554374d`
Date: Wed, 03 Aug 2022 15:07:57 +0000
Message-ID: <183173.c1204074993@nixpkgs.nixlore.dev>
In-Reply-To: <183173@nixpkgs.nixlore.dev>
References: <183173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183173#issuecomment-1204074993
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately it seems there's a bit of a chicken-and-egg problem because v0.3.15 depends on `etils`, which in turn depends on jax. There's a PR adding `etils` (https://github.com/NixOS/nixpkgs/pull/183052), but we can't merge it without jax building (unless we're willing to merge it in a broken state).
