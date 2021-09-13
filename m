From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radian: init at 0.5.11 and provide radianWrapper
Date: Mon, 13 Sep 2021 07:48:20 +0000
Message-ID: <137555.c917930518@nixpkgs.nixlore.dev>
In-Reply-To: <137555@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555#issuecomment-917930518
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @SuperSandro2000, I addressed your comments, but I couldn't get the tests passing in these packages unfortunately. I changed the `doCheck` comments explaining what went wrong in each package, and I at least got the tests to the point where they could run by providing the correct `checkInputs`. The tests for these packages are quite impure, and require a terminal and a working R setup in the test environment. I suspect it would be quite a bit of work to get them running.

It is desirable to get them running. However, for nixpkgs, we are more or less just asserting that the package is working as upstream expected, not necessarily trying to assert that a release is flawless. Running a subset of tests I would also say is fine.

Another possibility (which would be a bit more work) would be to do a scenario using radian, and add that simple scenario using radian through `passthru.tests`, this would be a validation that it "works for nixpkgs" :)
