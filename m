From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/lists: introduce ifilter0, uniqBy, uniq, and fastUnique
Date: Thu, 15 Apr 2021 00:30:34 +0000
Message-ID: <119286.c819935169@nixpkgs.nixlore.dev>
In-Reply-To: <119286@nixpkgs.nixlore.dev>
References: <119286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119286#issuecomment-819935169
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I considered using `filter`, …

After starting to write a comment to this effect, explaining why `filter` was not used and providing a short implementation for a theoretical VLA-free `filter`, I realized that this `filter` should probably be implemented in `lib/lists` and then used by `uniq`. This turned into `ifilter0`, which justifies existing on a future VLA-free–`filter` Nix by taking an `ipred` that is passed the current index, similar to `imap0`. This also still allows `uniqBy` to avoid construction of `{value, isDup}` pairs (via an `elemAt list` call in `ipred`). `ifilter0` is clearer to read than the previous `uniqBy` (or even similarly commented `uniqBy`), and `uniqBy` is *much* simpler & clearer to read.
