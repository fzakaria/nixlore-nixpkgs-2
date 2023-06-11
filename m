From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sun, 11 Jun 2023 19:55:56 +0000
Message-ID: <236382.r1473810817@nixpkgs.nixlore.dev>
In-Reply-To: <236382@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#pullrequestreview-1473810817
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That's very good. I thought it would be a lot harder.

I like that `frozen.nix` and `latest.nix` more or less contain the essential information about each specific version. However, the logic is still duplicated around – `default.nix` has special code for 2022 and 2023; the urls can be computed once in `default.nix`, like before; and similar (see comments).

I suggest we push further, and have a `make-tex-live.nix` that takes as input: the version info, the tlpdb.xz hash (just the hash, not the url!), tlpdb.nix, the binary sources, and fixed hashes. Then `frozen.nix` calls that function and plugs in whatever overrides are required (e.g. version-specific patches).
