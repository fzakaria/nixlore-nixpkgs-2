From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Mon, 05 Dec 2022 23:14:05 +0000
Message-ID: <194475.r1205428148@nixpkgs.nixlore.dev>
In-Reply-To: <194475@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#pullrequestreview-1205428148
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm totally in favor of this PR, but the way it's written makes it extremely difficult to review!

Could you please search-and-replace `finalAttrs` with `args` and `previousAttrs` with `args`?  That alone will cut the size of the diff in half.

Then please add a `let args = { src = args.src or null; ... }` to rebind (shadow) `args`.  That will cut the diff down to only a dozen lines changed or so -- way easier to review.

Thanks,
