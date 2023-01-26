From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Thu, 26 Jan 2023 09:43:16 +0000
Message-ID: <209063.r1270720249@nixpkgs.nixlore.dev>
In-Reply-To: <209063@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#pullrequestreview-1270720249
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please do not merge this.

It causes an extra three recompiles of `gcc` all platforms (six instead of three), even platforms for which it gives no benefit.

#209870 provides all the same benefits, with no extra rebuilds, and lets you start using `stdenv` as soon as the second compile of `gcc` is finished (i.e. in parallel with the third compile).
