From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Sun, 22 Aug 2021 22:10:38 +0000
Message-ID: <135345.c903337622@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-903337622
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit scared to remove GHC 8.10.2 to be honest, since significant work has flown into that recently and upstream [isn't really happy](https://mail.haskell.org/pipermail/glasgow-haskell-users/2021-August/027037.html) with the latest GHC releases, but maybe it's safe — difficult to tell without testing.

cc-ing @nh2 who has most recently worked on `ghc8102Binary` and has an interest in the musl binary GHC.

An option I could think of as well would be to have a `ghc8105Binary` (or `ghc8106Binary`) exclusively for bootstrapping `aarch64-darwin` for now and postpone upgrading until we have a GHC 8.10.7 release which finally puts an end to this saga. This would also avoid a full rebuild of the `haskellPackages` set, meaning we could potentially land this faster.

Would like to hear other opinions as well, haven't quite made my mind up yet.
