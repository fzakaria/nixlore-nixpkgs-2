From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: Drop default Perl package
Date: Wed, 13 Sep 2023 16:30:58 +0000
Message-ID: <254942.c1717957236@nixpkgs.nixlore.dev>
In-Reply-To: <254942@nixpkgs.nixlore.dev>
References: <254942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254942#issuecomment-1717957236
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems reasonable :+1: 

Some thoughts:

- There could be programs that indirectly depends on `perl` being in the path runtime (likely when used as a sed/awk replacement). I'd expect some hard to find breakage, maybe wait with this change until after 23.11?

- Couldn't `rsync` and `strace` be removed as well?

Some references from the past:
- https://github.com/NixOS/nixpkgs/pull/91213
- https://github.com/NixOS/nixpkgs/pull/97171
