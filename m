From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/types: add `number`
Date: Sun, 17 Jul 2022 19:36:17 +0000
Message-ID: <181834.c1186594967@nixpkgs.nixlore.dev>
In-Reply-To: <181834@nixpkgs.nixlore.dev>
References: <181834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181834#issuecomment-1186594967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`number` seems too precise. To me the most natural kind of number to be the default kind of number would be the natural numbers, extended with 0: non-negative numbers. How about `numeric`?

If we're going to accept floats, might as well accept the ~complex num~ quaternions ;)

> Integers are a subset of floats after all

64-bit integers are not a subset of 64-bit floats though. This makes the conversion leaky, and we shouldn't do it.

For a real solution (pun not intended) we should add arbitrary precision numbers to Nix. Would be nice not to have float quirks but support all of JSON nonetheless.
