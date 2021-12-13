From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM: cross compiled package set using llvm compilers
Date: Mon, 13 Dec 2021 14:01:20 +0000
Message-ID: <121323.c992509775@nixpkgs.nixlore.dev>
In-Reply-To: <121323@nixpkgs.nixlore.dev>
References: <121323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121323#issuecomment-992509775
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phirsch My idea would be to implement `-fsanitize=memory` as a hardening flag in `stdenv` (which would be disabled by default, I guess). Then there could be room for checking in the cc wrapper if that's actually supported (at least I would think so, not 100% sure) and it would also be possible to turn it off for packages where it wouldn't work either way (via `hardeningDisable`).

In any case, you could also start a thread on discourse, but here is also fine, probably.
