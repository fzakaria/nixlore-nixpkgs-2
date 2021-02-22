From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fix idris with megaparsec override
Date: Mon, 22 Feb 2021 23:12:18 +0000
Message-ID: <114005.c783745045@nixpkgs.nixlore.dev>
In-Reply-To: <114005@nixpkgs.nixlore.dev>
References: <114005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114005#issuecomment-783745045
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You must have a better method for getting those patch hashes than me..

Unfortunately you can't use `nix-prefetch-url` with `fetchpatch`, but you can use `sha256 = lib.fakeSha256;` and then the build wiill fail, but at least tell you the right hash.

`lib.fakeSha256` is actually just a shortcut for writing `"0000000000000000000000000000000000000000000000000000"` which is useful when determining hashes for all sorts of things in nixpkgs.
