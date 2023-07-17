From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: make rust jemalloc-sys use nixpkgs jemalloc build
Date: Mon, 17 Jul 2023 21:36:08 +0000
Message-ID: <243324.c1638919345@nixpkgs.nixlore.dev>
In-Reply-To: <243324@nixpkgs.nixlore.dev>
References: <243324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243324#issuecomment-1638919345
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can create a prefixed (as is currently in this PR) and only-prefixed-on-some-platforms version.
However for the only-prefixed-on-some-platforms version we need to exactly match the list [here](https://github.com/tikv/jemallocator/blob/0fef73074b57e8b1e6abb3d6beedfb823fce01bc/jemalloc-sys/src/env.rs#L17) and hope that it doesn't change too much across versions of the (tikv-)jemallocator crates.

Then choosing the correct version of the hook should be a matter of trial-and-error.

Then _another_ challenge is finding all rust packages that build with jemallocator
