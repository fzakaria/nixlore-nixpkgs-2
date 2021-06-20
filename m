From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Sun, 20 Jun 2021 13:39:25 +0000
Message-ID: <122586.c864556829@nixpkgs.nixlore.dev>
In-Reply-To: <122586@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-864556829
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nh2 is also maintaining static builds, though I think their approach is to use `pkgsMusl` rather than `pkgsStatic` due to issues like TemplateHaskell.

That is correct, TH execution loads `.so` files by default so we need to have both `.so` and `.a` files around. `pkgsStatic` disables `.so` files where it can.

> Indeed, IIRC musl was chosen for `pkgsStatic` only because glibc was hard to statically link.

Yes, glibc maintainers do not really like / care about static linking, and it shows in some places, for example networking functionality.
