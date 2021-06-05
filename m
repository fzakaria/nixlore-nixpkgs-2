From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.13.1 -> 0.14.0
Date: Sat, 05 Jun 2021 03:10:51 +0000
Message-ID: <125655.c855174003@nixpkgs.nixlore.dev>
In-Reply-To: <125655@nixpkgs.nixlore.dev>
References: <125655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125655#issuecomment-855174003
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice thanks a lot for your input on this, I'm adding comments for our future selves to remember :-)

I have one more question. You overrode the checkPhase because of the need to pass an env var to cargo test, correct?
the checkPhase is
`checkPhase = "TZDIR=${tzdata}/share/zoneinfo cargo test --no-default-features --features ${lib.concatStringsSep "," features} -- --test-threads 1;`
The idea was to not define that TZDIR variable for the buildPhase since it's not needed, correct? 
I'm asking since the `--test-threads 1` can be enabled by having `dontUseCargoParallelTests = true;` and there is a `checkFlags` variable that can be passed.
