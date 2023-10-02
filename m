From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Mon, 02 Oct 2023 02:52:58 +0000
Message-ID: <257452.c1742335642@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1742335642
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW i updated PR #258203 to restore the original unit tests excludes, eliminated deepClone to revert to not providing the commit hash to the build. I realized that the httpfs extension was not being built so modified the cmakeFlags so it is -- and removed additional unit tests that were using it to access the network.
nixpkgs-review passed. I made an attempt to create a diff to this PR -- merge ok, push to github looked wrong so killed it.

only hacky thing in that PR is that the library/duckdb/default.nix patch contains the patch used in the python module as i wasn't sure how to append the patches list when `patches` is provided by `inherit (duckdb) patches`.
