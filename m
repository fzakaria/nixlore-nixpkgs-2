From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fractal: Test timeout on aarch64-linux
Date: Fri, 30 Oct 2020 17:30:16 +0000
Message-ID: <99533.c719691622@nixpkgs.nixlore.dev>
In-Reply-To: <99533@nixpkgs.nixlore.dev>
References: <99533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99533#issuecomment-719691622
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see you are building on arm and two build cores (`-j2 -l2`) or so...

So the above might not help enough.

The failed test log appears to confirm the problem is building the code under test .. during a "test" that is subject to timeout.

Maybe bugging upstream about it would make sense, but I'm not sure if this is a bug in their normal/targeted compilation+development workflows.

Alternative ideas:
* Disable test on aarch64 (not ideal but worth considering)?
* Explicitly build the code in debug mode (or whatever is needed) as part of build phase, probably in addition to release :( (preserving the double-building behavior but doing it outside the test harness timeout).
* (not sure if reasonable) test the code as built and installed

I don't know rust very well (mostly from packaging them with nix) so apologies if I'm off on some of the bits re:testing-what-is-shipped (I suppose they might test both or testing builds "side" files or any number of things, and don't mean to unduly malign their practices I just am reporting what it looks like to me :innocent: ).
