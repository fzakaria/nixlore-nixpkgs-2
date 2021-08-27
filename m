From: "hiddeco" <hiddeco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd: 0.16.2 -> 0.17.0
Date: Fri, 27 Aug 2021 14:13:41 +0000
Message-ID: <135904.c907235355@nixpkgs.nixlore.dev>
In-Reply-To: <135904@nixpkgs.nixlore.dev>
References: <135904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135904#issuecomment-907235355
X-GitHub-Login: hiddeco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you aware that at present none of the test suite is actually run? I find this tricky because the package itself attempts to mimic some of the logic in our `Makefile`, making it error prone to changes in how we expect (prerequisites of) builds to be run, without any executed tests.

```console
Cannot nix-instantiate `fluxcd.passthru.tests' because:
error: attribute 'tests' in selection path 'fluxcd.passthru.tests' not found
...
running tests
testing: warning: no tests to run
PASS
ok      github.com/fluxcd/flux2/cmd/flux        0.246s [no tests to run]
```
