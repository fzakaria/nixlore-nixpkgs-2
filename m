From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Fri, 28 Jun 2024 09:58:04 +0000
Message-ID: <221608.r2147537097@nixpkgs.nixlore.dev>
In-Reply-To: <221608@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#pullrequestreview-2147537097
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> These are mostly inteded for use with Nix flakes




The motivating use case is [a sneaky performance/robustness hazard](https://github.com/NixOS/nixpkgs/pull/221608/files/d65b3968a0a1eb7659b75b78160c6b75dde3ee57#r1147483117), by evaluating *all* packages instead of just the one that's requested, so we probably shouldn't do this, and instead advise users on how to achieve the same result efficiently, for example by using a nesting of `concatMapAttrs` to create their `packages` attrsets.

I am very sorry about this, but this is actually a hard problem to solve because this is a fundamental property of "attribute trees" that people want to use, and we can hardly blame them.
