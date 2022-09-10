From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: testVersion: automatically detect package
Date: Sat, 10 Sep 2022 11:27:53 +0000
Message-ID: <190577.c1242709726@nixpkgs.nixlore.dev>
In-Reply-To: <190577@nixpkgs.nixlore.dev>
References: <190577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190577#issuecomment-1242709726
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> passthru.tests.version = testers.testVersion {};

The purpose of `passthru` is to humbly set attributes on the package attrset, so unless we change it to do something it wasn't designed to do, it shouldn't work, because the expression `testers.testVersion {}` has no reference to the package.

I can imagine a module-system-like module that can express your intent even more concisely, but for now we don't have such a feature in `mkDerivation`.
