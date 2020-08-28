From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test*: remove perl test driver
Date: Fri, 28 Aug 2020 02:20:28 +0000
Message-ID: <96396.c682287275@nixpkgs.nixlore.dev>
In-Reply-To: <96396@nixpkgs.nixlore.dev>
References: <96396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96396#issuecomment-682287275
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, however could we please address #72964 before merging this? Most of the tests in nixpkgs are rather simple, but as soon as you use Nix to parameterize tests you'll get random failures with black.

Or if you disable linting on your test suite wholesale, then an evaluation of all your packages produces a screenful of `Linting is disabled!` lines.  I've created #96515 to hopefully start a discussion.

Before removing the Perl driver, I'm more concerned about #86889.  It's pretty easy to hang the Python test driver with a test that produces a lot of output on stderr.  In my experience it isn't even intermittently; if the test writes thousands of lines, it's going to hang.  This is a regression compared to the Perl driver.
