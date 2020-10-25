From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Sun, 25 Oct 2020 15:13:04 +0000
Message-ID: <101533.r516368396@nixpkgs.nixlore.dev>
In-Reply-To: <101533@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#pullrequestreview-516368396
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That looks pretty good already. 

It is customary for python packages to get the `checkPhase` running. Currently no tests are being found, even though upstream has tests. This is because the PyPi Package doesn't include any.

```
----------------------------------------------------------------------
Ran 0 tests in 0.001s
```

Also the default `checkPhase` might not work for this package. To find out how the test suite is run it is usually helpful to check how their CI is set up.

https://github.com/mingrammer/diagrams/blob/master/.github/workflows/test.yml#L35

Please try and get the tests running.
