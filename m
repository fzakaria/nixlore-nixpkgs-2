From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval of nixpkgs fails (flakes)
Date: Thu, 18 Feb 2021 12:31:57 +0000
Message-ID: <97176.c781310847@nixpkgs.nixlore.dev>
In-Reply-To: <97176@nixpkgs.nixlore.dev>
References: <97176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97176#issuecomment-781310847
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The approach @teto took produces the same error. But obviously, those fetchers used to be called with the full fetchurl, so there is something going wrong with stdenv bootstrap. Bug is also, as of now, producible with `nix build` on the commenter's experimental top-level flake [1]

[1]: This was apparently caused by the use of `traceSeq` in the code being experimented on.
