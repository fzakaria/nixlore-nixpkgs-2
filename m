From: "ifreund" <ifreund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig 0.10.1: SIGILL on SSE4a instruction insertq
Date: Wed, 08 Feb 2023 12:52:24 +0000
Message-ID: <214356.c1422547815@nixpkgs.nixlore.dev>
In-Reply-To: <214356@nixpkgs.nixlore.dev>
References: <214356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214356#issuecomment-1422547815
X-GitHub-Login: ifreund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regardless of how the discussion in #214440 ends up, a patch that passes `-DZIG_TARGET_MCPU=baseline` when building the zig compiler would fix the originally reported immediate issue here.

I don't use or contribute to nixos personally, but from my outside perspective it seems sensible to merge that simple fix now while the discussion on the longer term direction to take on #214440 continues. I personally think some kind of helper function to automatically pass `-Dcpu=baseline` is the better solution there fwiw.

Changing the defaults compared to upstream zig for all users of nix seems very heavy handed and will cause confusion long term.
