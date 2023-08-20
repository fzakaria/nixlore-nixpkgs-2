From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sun, 20 Aug 2023 10:41:41 +0000
Message-ID: <245394.c1685251099@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1685251099
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would advise some narrow-scoped integration tests that carry out some basic inter-component transaction, in addition to simple tests to verify that all components are up.

For example, pushing a new repo to `git` would test the full integration between `git`, `meta` and any intervening databases (you know, that thing that goes under the name of "thread testing"), and that would suffice, I think. After all, upstream already carries out their set of application tests, so we just need to ascertain that our inter-service connections work.

By the way, @tomberek, since you are the original maintainer of this module, do you have any working configuration for a multi-service Sourcehut installation to show us and that can guide us through some of the basic pitfalls? Many of the hurdles that I am encountering are being solved by reading other people's configs.
