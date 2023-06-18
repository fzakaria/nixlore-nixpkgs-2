From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sun, 18 Jun 2023 22:16:48 +0000
Message-ID: <238331.c1596288541@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1596288541
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it'd be better to hoist the placeholder functions outside of the top-level function in their own `let` to ensure they're in a consistent empty scope?

I guess that'd make the import cache ensure that it'd work even if `lib/systems/default.nix` is imported multiple times, but that doesn't happen in normal circumstances anyways afaik.

>  It depends on equality of the entire scope, including variables that aren't mentioned in the expressions being compared.

Construction is more accurate, it's not like it compares anything except pointers…
