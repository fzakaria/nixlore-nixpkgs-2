From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: 8.9 -> 9.2
Date: Thu, 26 Nov 2020 12:02:27 +0000
Message-ID: <101447.c734258933@nixpkgs.nixlore.dev>
In-Reply-To: <101447@nixpkgs.nixlore.dev>
References: <101447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101447#issuecomment-734258933
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding sage-tests, it eats resources so much and takes hours so it is difficult to say it is a bug or usual run. My machine gets stuck at a different test...

It might help to [run the test in isolation](https://github.com/NixOS/nixpkgs/pull/70474#issuecomment-714360025).

> Is it normal that there isn't any cpu activity for long stretches of time while running the tests?

No, at least I never noticed that. And I think I would have. If I had to guess, I'd say sage is waiting for some external process that isn't giving the expected reply. It uses `pexpect` to communicate with some dependencies, which can be brittle since it can depend on the exact formatting of the dependency's output. 

You can re-enable timeouts in the test-suite in `sage-tests.nix`. It currently disables them by passing `--timeout=0` to ensure deterministic/reproducible runs on slow or "overworked" machines. If you enable timeouts it should tell you which test is hanging.
