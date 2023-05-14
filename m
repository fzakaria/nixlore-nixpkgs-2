From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: 3.0.8 -> 3.0.9
Date: Sun, 14 May 2023 11:05:58 +0000
Message-ID: <226568.c1546873063@nixpkgs.nixlore.dev>
In-Reply-To: <226568@nixpkgs.nixlore.dev>
References: <226568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226568#issuecomment-1546873063
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The final outputs have different operating principles, but the build processes look remarkably similar, and are based on the same source tree. Could they be built at the same time in a package that has multiple outputs? Could one of them simply be an `.overrideAttrs` of the other? Could they share a `generic.nix` with all the common parts?

I would look at doing it myself but I'm not a user of either package, so couldn't vouch for the end result.

The only immediate incompatibility I can see between the two of them is `modsecurity_standalone` using `--enable-static`.

~The more I look actually, it seems the confusion between the two packages is so great that `libmodsecurity` has had `nixosTests.nginx-modsecurity` added to its `passthru.tests`, but that actually uses `modsecurity_standalone`! So that also means that once we move that to the right package, the `libmodsecurity` package has no tests.~ hold on, it looks like this changed recently so this is actually now correct. Still, the confusion doesn't need to exist.
