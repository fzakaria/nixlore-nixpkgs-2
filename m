From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.yq: update, repackage as library, fix tests
Date: Mon, 21 Sep 2020 01:28:44 +0000
Message-ID: <98282.c695866389@nixpkgs.nixlore.dev>
In-Reply-To: <98282@nixpkgs.nixlore.dev>
References: <98282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98282#issuecomment-695866389
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One remaining test issue.



One test requires a certain exit code dependant on `sys.stdin.isatty()`:

```
       self.run_yq("{}", [], expect_exit_codes={0} if sys.stdin.isatty() else {2})
```

https://github.com/kislyuk/yq/blob/v2.11.0/test/test.py#L87

Running the tests I get

```
E           SystemExit: 0
[...]
E   AssertionError: 0 not found in {2}
```

https://github.com/kislyuk/yq/blob/v2.11.0/test/test.py#L46-L47

So it thinks the test is not executed from a tty. Is that correct for our tests?
