From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fractal: Test timeout on aarch64-linux
Date: Fri, 30 Oct 2020 17:21:06 +0000
Message-ID: <99533.c719686360@nixpkgs.nixlore.dev>
In-Reply-To: <99533@nixpkgs.nixlore.dev>
References: <99533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99533#issuecomment-719686360
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, not sure if this'll help but for some time I had the following in the postPatch:

```
substituteInPlace scripts/test.sh --replace 'cargo test -j1' 'cargo test'
```

with comment about "not limiting tests to single thread" and "don't limit build threads for tests".

Don't suppose adding that helps?

I noticed the script still has `--test-threads 1`.

So this change frees the test.sh script's `cargo test` invocation to build things with more cores (since it uses debug for that, not the release actually built which seems both useful (esp if debug means extra checking?) and sadface re:testing what is shipped, but nevermind).

If this helps (preferably consistently so, but that may be hard to test) this should be an easy PR.  Sorry for sitting on it, I think I was never sure if this helped or was "lucky" (failure happened on an (over)loaded build machine) but seems like might help and if fixes things reliably for you or anyone else that's a promising finding :).
