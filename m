From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected dependencies when building docker image
Date: Sat, 22 Jan 2022 20:36:31 +0000
Message-ID: <155924.c1019353950@nixpkgs.nixlore.dev>
In-Reply-To: <155924@nixpkgs.nixlore.dev>
References: <155924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155924#issuecomment-1019353950
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It makes me wonder if there's a way to not include the library to begin with. Libraries in cabal files are internal if they're named, but using the name "lib" in my example didn't prevent it from being included. Is that perhaps a bug in how Nix builds cabal projects?

It appears so, I've filed <https://github.com/NixOS/cabal2nix/issues/539> for now. It does, however, not really matter in most cases that are of concern to us (pure executable packages need manual intervention anyways most of the time and the rest we ship is mostly libraries), so I don't think it's a particularly urgent issue.

I'll close this issue, since everything described is working as intended/expected, but do feel free to ask further questions in this thread if you have any.
