From: "metatoaster" <metatoaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.django-compressor: Enable more tests
Date: Sat, 27 Aug 2022 22:46:35 +0000
Message-ID: <186298.c1229283376@nixpkgs.nixlore.dev>
In-Reply-To: <186298@nixpkgs.nixlore.dev>
References: <186298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186298#issuecomment-1229283376
X-GitHub-Login: metatoaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They might not work because they require internet access too?

None of the tests require internet access.  Which tests have failed? It is very difficult to run tests on `calmjs` on the raw source before it is registered as part of the working set with the Python installation (it needs to be fully installed as considered by Python), though given distributions for some reason enforce the requirement to run the tests _before_ installation (despite Python packaging convention where tests are only usable after installation given that's the point when imports work normally - yes while I am aware this can be forced with `PYTHONPATH` but this is not standard behavior).

Also, tests that require the package to be fully installed will simply not work (as these tests are against the integration of the fully installed version of this package with the Python packaging system), please set the environment variable `CALMJS_SKIP_INTEGRATION` to a non falsey value (e.g. `1`) and run the test suite against the non-installed version of the source tree.
