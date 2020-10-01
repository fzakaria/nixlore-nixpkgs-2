From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyelftools: 0.26 -> unstable-09-23
Date: Thu, 01 Oct 2020 17:42:50 +0000
Message-ID: <99202.c702293307@nixpkgs.nixlore.dev>
In-Reply-To: <99202@nixpkgs.nixlore.dev>
References: <99202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99202#issuecomment-702293307
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Thanks!

For the record, I considered using the `readelf` from `nixpkgs` but here is a comment in the test file upstream:

> Set the path for calling readelf. We carry our own version of readelf around, because binutils tend to change its output even between daily builds of the same minor release and keeping track is a headache.

https://github.com/eliben/pyelftools/blob/49ffaf4f956d87934bdf820284c313090a666720/test/run_readelf_tests.py#L31-L33

So in the end, using a different version than their "hardcoded" one will probably trigger a lot of test failures.
