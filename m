From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Fri, 14 Jan 2022 13:01:16 +0000
Message-ID: <152626.c1013097663@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1013097663
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kind of tests I mean are the integration tests, located in `nixos/tests/`. For example, `nixos/tests/cockroachdb.nix` is such a test. They are collected in a file `nixos/tests/all-tests.nix`, and there is an entry `cockroachdb = handleTestOn ["x86_64-linux"] ./cockroachdb.nix {};`, which is why there is an integration test for cockroach.

Ofborg is aware of these tests and one can make it run a test by pinging it the way I did, and there are also situations where it can derive from the commit message or PR title that it should run a test. Normally. Unfortunately the cockroach tests are so intricate that they cannot be run on ofborg reasonably, so one needs to run them manually, like this:

```
nix-build nixos/tests/cockroachdb.nix
```

This will take a few minutes, since the cockroach tests are really thorough.

Now if you look at the cockroach test, you'll see that there is a function `makeNode` which basically defines a NixOS config with cockroach enabled. The package used for this service is the default, `cockroachdb`, but it can be configured with the setting [`services.cockroachdb.package`](https://search.nixos.org/options?channel=unstable&show=services.cockroachdb.package&from=0&size=50&sort=relevance&type=packages&query=cockroach). The idea is to define a test for every version of cockroach, and to run all of them. This can be done by parametrising the current test over the cockroach package, and then creating an attrset with one test per version, which is traversed with the function `discoverTests`. (See e.g. the VSCodium test.)
