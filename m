From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustywind: 0.17.0 -> 0.18.0
Date: Sat, 12 Aug 2023 08:49:59 +0000
Message-ID: <248597.c1675798232@nixpkgs.nixlore.dev>
In-Reply-To: <248597@nixpkgs.nixlore.dev>
References: <248597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248597#issuecomment-1675798232
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/avencera/rustywind/pull/77 added a dependency on the `ureq` crate, which transitively pulls in `ring`. The random number generator in `ring` requires linking to the `Security` framework on macOS, so that needs to be added.

For reference, the code for that is:

https://github.com/briansmith/ring/blob/85c435c9e54475baef924ad40d5da80a6620d7de/src/rand.rs#L388

The latest code on ring's master branch has changed this; I'm not sure if it no longer depends on Security or if it still does but hidden behind a separate crate.
