From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.cvxopt: 1.2.6 -> 1.2.7
Date: Wed, 22 Sep 2021 21:38:13 +0000
Message-ID: <138881.c925349513@nixpkgs.nixlore.dev>
In-Reply-To: <138881@nixpkgs.nixlore.dev>
References: <138881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138881#issuecomment-925349513
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New failure on macos 10.15:

```
builder for '/nix/store/81hqpgffk89b8ciwvhsyxx8xx3r4rakp-python3.8-osqp-0.6.2.post0.drv' failed with exit code 1; last 10 log lines:
          pool.map(f, range(n_rep))
          t_parallel = time.time() - tic
      
  >       self.assertLess(t_parallel, t_serial)
  E       AssertionError: 22.18559694290161 not less than 19.78060483932495
  
  module/tests/multithread_test.py:55: AssertionError
  =========================== short test summary info ============================
  FAILED module/tests/multithread_test.py::multithread_tests::test_multithread
  ============ 1 failed, 51 passed, 1 deselected in 93.19s (0:01:33) =============
```

Edit: though, hmm, this is a timing-based failure & is probably spurious.

Edit2: yup, re-running allows this to pass.
