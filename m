From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: support Apple Silicon on head/9.2.1
Date: Sat, 28 Aug 2021 19:17:56 +0000
Message-ID: <136049.c907676441@nixpkgs.nixlore.dev>
In-Reply-To: <136049@nixpkgs.nixlore.dev>
References: <136049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136049#issuecomment-907676441
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to keep the GHC 8.10.2 bindist until

* We know that GHC 8.10.7 is finally a *good* release and we have a bindist for that version
* We have debugged and fixed `pkgsMusl.ghc` and made sure it also bootstraps fine on musl with `ghc8105Binary` / `ghc8107Binary` (which we can't really do atm), I think we owe this to @nh2 who has poured significant time and effort into `ghc8102Binary` to make sure it works in a variety of scenarios

Also of course not upgrading the binary GHC would make merging this PR much more of a no-brainer as no set rebuild would be required for any platform other than `aarch64-darwin`.
