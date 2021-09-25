From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.05] hedgedoc: 1.8.2 -> 1.9.0, fixes CVE-2021-39175
Date: Sat, 25 Sep 2021 22:19:37 +0000
Message-ID: <139238.c927190394@nixpkgs.nixlore.dev>
In-Reply-To: <139238@nixpkgs.nixlore.dev>
References: <139238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139238#issuecomment-927190394
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the overall cause is that the store-path with the new hash (i.e. the store-path that doesn't mismatch) is missing a submodule while the problematic store-path doesn't.

However, both stem from the same derivation (`/nix/store/zr0dr0cczfgbdyl3y08mipv90wz8xl52-js-sequence-diagrams-bda0e49.drv`). Not sure how that's possible so far, but I'll see.
