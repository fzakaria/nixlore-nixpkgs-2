From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped: add darwin.Security build input
Date: Mon, 20 Mar 2023 22:45:30 +0000
Message-ID: <222243.c1477043182@nixpkgs.nixlore.dev>
In-Reply-To: <222243@nixpkgs.nixlore.dev>
References: <222243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222243#issuecomment-1477043182
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If nimble needs this library then it might need to be added to the compiler wrapper.

Good point! I'm not very familiar with `nim` but I think https://github.com/nim-lang/Nim/blob/6166b796ba159f8aaeb741cc2359ae32037262eb/lib/std/sysrand.nim#L234-L235 implies `nim` will inject that linker flag into every `std/sysrand` user. I did not find direct imports of `std/sysrand` in `nimble` though.

Should it be implemented via `propagatedBuildInputs` against `nim` and `nim-unwrapped`?
