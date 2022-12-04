From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sun, 04 Dec 2022 21:17:24 +0000
Message-ID: <197222.c1336519451@nixpkgs.nixlore.dev>
In-Reply-To: <197222@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#issuecomment-1336519451
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I misinterpreted the test results, the environment variables were indeed being passed.
What happened instead is that our CBC build exposes an API that is older than what MIP expects, resulting in a general failure. Unfortunately enough, I didn't notice this discrepancy while testing the package manually on some LPs.

I am now reverting back to the built-in library and re-running all the tests.

It seems like there is no better way of doing this without placing additional maintenance effort on the Nixpkgs side, as a custom derivation of CBC coming from an [untagged commit on master](https://github.com/coin-or/python-mip/issues/239#issuecomment-1242791157) would be needed. This would entail keeping track of all commits that modify the pre-compiled binary, guessing the corresponding commits on CBC's master, and then maintaining this more up-to-date derivation separately.

Judging from issues like coin-or/python-mip#165 and coin-or/python-mip#239, upstream is having a hard time following a consistent and transparent release process for Python MIP, therefore this solution will be necessary as long as they won't solve their organizational problems.
