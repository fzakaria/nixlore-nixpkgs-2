From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Mon, 11 Apr 2022 00:18:08 +0000
Message-ID: <168113.c1094421126@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1094421126
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GHC supports PowerPC in general (see [this wiki page](https://gitlab.haskell.org/ghc/ghc/-/wikis/platforms))

That's actually what I'm working on next...

> `isPower != isPowerPC`, though, so this would succeed for `powerpc64` and `powerpc64le`, as `isPower` checks the CPU family?!

Sorry, I cut-and-pasted that line from an unsubmitted earlier version of this PR by mistake.  I have corrected my comment at the top of the thread.  That line [currently reads](https://github.com/NixOS/nixpkgs/blob/d1d08034f2a9ee74ce66b949afe1e24a189f09a1/pkgs/os-specific/linux/kernel/common-config.nix#L32):

```
  (stdenv.hostPlatform.isPowerPC && stdenv.hostPlatform.is64bit) ||
```

> the predicate should be changed to `isPower` everywhere GHC-related, I believe.

Sorry, I don't quite understand?  This PR changes the predicate *from* `isPower` *to* `isPower32BigEndian`.  (maybe this was a result of the confusion I caused with my error above).
