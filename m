From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/packages: Improve `checkFlags` handling
Date: Mon, 02 May 2022 14:45:36 +0000
Message-ID: <171177.c1114984441@nixpkgs.nixlore.dev>
In-Reply-To: <171177@nixpkgs.nixlore.dev>
References: <171177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171177#issuecomment-1114984441
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the actual (not just a hypothetical) use case for `buildGo*` to need `checkFlagsArray`? Really don't want to add it without very compelling reasons.

Identical to the reason `makeFlagsArray`. Shell makes it unbearably hard (mundane escaping) or impossible to pass parameters that include space, square brackets, etc.

I hit this while I was trying to skip some tests that triggered a local networking issue with OfBorg's Linux runners [in another PR](https://github.com/NixOS/nixpkgs/pull/170566). The arguments I needed to pass were `-run` `'Test([^(Post)|^(NewDefaultTransport)])'`. With `checkFlagsArray` it's possible, with just `checkFlags` the regular expression gets swallowed.
