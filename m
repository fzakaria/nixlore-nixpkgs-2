From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bsuite: Enable more tests
Date: Sun, 17 Jul 2022 22:24:45 +0000
Message-ID: <181827.c1186618423@nixpkgs.nixlore.dev>
In-Reply-To: <181827@nixpkgs.nixlore.dev>
References: <181827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181827#issuecomment-1186618423
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way of doing this, perhaps less odd, is taking both `rlax` _and itself_, `bsuite` as arguments and then doing:

```
  passthru.tests.withFullTests = bsuite.overrideAttrs (oldAttrs: {
    disabledTestPaths = [];
    checkInputs = oldAttrs.checkInputs ++ [ rlax ];
  });
```

This keeps things far closer to the normal pattern we use for checks rather than having a package that takes the test suite from another package as its `src`. It also would mean neglecting to run the passthru tests would result in a subset still being run.

(In an ideal world `buildPythonPackage` would support the same `finalAttrs` mechanism as `mkDerivation` to reduce the weirdness even further)
