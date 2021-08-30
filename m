From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Results of numpy `checkPhase` are ignored
Date: Mon, 30 Aug 2021 21:33:53 +0000
Message-ID: <136238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136238
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though we run `numpy`'s tests in the `checkPhase`, we call them in a manner that doesn't forward the success/failure through to the exit code. So to Nix they appear to pass no matter what.

Our call:

```
${python.interpreter} -c 'import numpy; numpy.test("fast", verbose=10)'
```

See the relevant line of `numpy.test()`: https://github.com/numpy/numpy/blob/b21ad7c5ee0cd76ea41bb519877804457d1776f8/numpy/_pytesttester.py#L204

Now, in some ways it's not as serious as it sounds because we still "test" our `numpy` releases through the countless packages we have that depend on it and have their own tests enabled. But it would be nice to either be able to catch problems earlier or more thoroughly (_or_ maybe not waste the time running them at all if we don't care about their result).

Fixing this situation will almost certainly involve dealing with numpy's more commonly failing tests (which I think are often numerical accuracy related), and I'm guessing we might need to do something bespoke for a test-skipping mechanism there.

[NumPy's testing documentation](https://numpy.org/doc/stable/reference/testing.html) suggests that some tests might be slightly randomized, in which case we might also like to figure out how to fix the seed too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136238
