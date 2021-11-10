From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: add x86_64-darwin hostPlatform
Date: Wed, 10 Nov 2021 21:09:45 +0000
Message-ID: <145407.c965747793@nixpkgs.nixlore.dev>
In-Reply-To: <145407@nixpkgs.nixlore.dev>
References: <145407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145407#issuecomment-965747793
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm not surprised there are eval errors. Even for subsets of the cross-stdenv which don't infinite-loop, there are missing pieces:

```
nix-build -A pkgsCross.x86_64-darwin.stdenv.cc.bintools
error: don't yet have a `targetPackages.darwin.LibsystemCross for x86_64-apple-darwin`
```

That's okay though, we can work on building these up in a piecemeal fashion. For now, the platform definition in this PR is correct and nice to have.
