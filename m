From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] `types.path`: Do not allow lists of strings
Date: Thu, 29 Dec 2022 11:16:26 +0000
Message-ID: <208168.c1367248706@nixpkgs.nixlore.dev>
In-Reply-To: <208168@nixpkgs.nixlore.dev>
References: <208168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208168#issuecomment-1367248706
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> naming of the two functions

I've tried to stay close to both the existing name and the Nix (C++) code. "Stringlike" is not an existing concept in Nix or Nixpkgs.

> I think the original `isCoercibleToString` is clear in what it means

It appears clear, but people have used it wrong because the name is not precise. Ostensibly they've expected it to work like `coerceToString(more = false)`, but we can't just change the meaning of the function.
Arguably they were reasonable to make that assumption. In Nix, the default is `more = false`, and it is about coercions, not the `toString` function. These coercions are used for string concatenation, interpolation, functions like `baseNameOf`, etc, so people expect this.
