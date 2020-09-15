From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php build with cliSupport = false fails
Date: Tue, 15 Sep 2020 00:21:17 +0000
Message-ID: <97382.c692386481@nixpkgs.nixlore.dev>
In-Reply-To: <97382@nixpkgs.nixlore.dev>
References: <97382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97382#issuecomment-692386481
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gdamjan I'm not an expert on `php` compilation flags, but I would *assume* at least **one** `sapi` is required to build `php`. Someone correct me if I'm wrong.

If I try to build a minimal `php` like you did, but enable `cliSupport` everything compiles fine and I get a valid `php` binary. If I try to build a minimal `php` like you did, but enable `cgiSupport` everything seems to compile fine but some tests fail (probably a separate issue).

I think this is probably what you want: `nix-build -E 'with import <nixpkgs> {}; php.override { cliSupport = true; fpmSupport = false; cgiSupport = false; embedSupport = true; apxs2Support = false; }'`
