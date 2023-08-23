From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xapian, xapian-omega, python3Packages.xapian: 1.4.22 -> 1.4.24
Date: Wed, 23 Aug 2023 15:14:27 +0000
Message-ID: <249589.c1690149423@nixpkgs.nixlore.dev>
In-Reply-To: <249589@nixpkgs.nixlore.dev>
References: <249589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249589#issuecomment-1690149423
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I add:
```
__darwinAllowLocalNetworking = true;
```
to the `generic` derivation in `xapian`, I was able to build it successfully on my aarch64-darwin machine. I only needed to add that because I have the sandbox on, so it probably isn't needed on Hydra.

The name of the patch is `skip-flaky-darwin-test.patch` though, so one run doesn't say much. We can try removing it and monitoring how to does on Hydra.
