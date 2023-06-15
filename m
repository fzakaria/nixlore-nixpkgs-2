From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 5.0.3 -> 6.0.4
Date: Thu, 15 Jun 2023 17:34:03 +0000
Message-ID: <237929.r1482096847@nixpkgs.nixlore.dev>
In-Reply-To: <237929@nixpkgs.nixlore.dev>
References: <237929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237929#pullrequestreview-1482096847
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@DChalcraft because the sha256 values for columnar & manticoresearch are unchanged, this just fetches the old versions out of the nix store and rebuilds them - if you run `result/bin/searchd --version` you'll see 5.0.3 in the output.

It's possible to precompute what the sha256 will be with `nix-prefetch-url`, but honestly I usually just tweak a single character of the existing hash, try & build, and then re-update the hash from the resulting error message.
