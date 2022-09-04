From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.bcrypt: 3.2.2 -> 4.0.0
Date: Sun, 04 Sep 2022 12:20:06 +0000
Message-ID: <188700.c1236326017@nixpkgs.nixlore.dev>
In-Reply-To: <188700@nixpkgs.nixlore.dev>
References: <188700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188700#issuecomment-1236326017
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to master for testing, on macos 10.15 `passlib` fails with:
```
______________________ CryptContextTest.test_dummy_verify ______________________

self = <passlib.tests.test_context.CryptContextTest testMethod=test_dummy_verify>

    def test_dummy_verify(self):
        """
        dummy_verify() method
        """
        # check dummy_verify() takes expected time
        expected = 0.05
        accuracy = 0.2
        handler = DelayHash.using()
        handler.delay = expected
        ctx = CryptContext(schemes=[handler])
        ctx.dummy_verify()  # prime the memoized helpers
        elapsed, _ = time_call(ctx.dummy_verify)
>       self.assertAlmostEqual(elapsed, expected, delta=expected * accuracy)
E       AssertionError: 0.06496206690000009 != 0.05 within 0.010000000000000002 delta (0.014962066900000084 difference)

passlib/tests/test_context.py:1605: AssertionError
```
Looks like a timing-based test to me.
