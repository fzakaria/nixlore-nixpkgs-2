From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: 2.9.0.beta9 -> 2.9.0.beta10
Date: Sat, 01 Oct 2022 17:35:32 +0000
Message-ID: <193766.c1264432289@nixpkgs.nixlore.dev>
In-Reply-To: <193766@nixpkgs.nixlore.dev>
References: <193766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193766#issuecomment-1264432289
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly `nixosTests.discourse` WFM, but `discourse.tests` gives me:

```
error: The option `machine' is used but not defined.
```

I see the slightly funny way the `passthru.tests` are defined - is this an attempt to make sure the actual package in question is the one being tested by the nixos test? If so, perhaps the way the recently added `varnish` tests use the `finalAttrs.finalPackage` mechanism to achieve this would prove more robust?
