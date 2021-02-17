From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 0.9.1 -> 0.9.3
Date: Wed, 17 Feb 2021 16:28:46 +0000
Message-ID: <113399.c780679352@nixpkgs.nixlore.dev>
In-Reply-To: <113399@nixpkgs.nixlore.dev>
References: <113399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113399#issuecomment-780679352
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the bot hit an issue with cvxpy on aarch64: https://hydra.nixos.org/job/nixpkgs/trunk/python38Packages.cvxpy.aarch64-linux. We may need to disable a test there.

One test seems quite a bit off:

```
cvxpy/tests/base_test.py:38: in assertAlmostEqual
    super(BaseTest, self).assertAlmostEqual(a, b, places=places, delta=delta)
E   AssertionError: 7945.000004659319 != 8373 within 4 places (427.9999953406814 difference)
```

I don't think it's a good idea to disable tests unless we know what is going on (and/or report it upstream). Since we are two minor versions behind, I have created a PR (#113412). If the problem persists, we should probably report the test failure upstream.
