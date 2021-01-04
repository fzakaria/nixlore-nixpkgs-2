From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [reverted] python2 and python3: reproducible builds
Date: Mon, 04 Jan 2021 14:05:00 +0000
Message-ID: <107965.c753993162@nixpkgs.nixlore.dev>
In-Reply-To: <107965@nixpkgs.nixlore.dev>
References: <107965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107965#issuecomment-753993162
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through this PR briefly, and I was wondering if it's possible to have the optimizations as a deterministic input. That would probably be a separate PR, though.

Something like:
1. Generate optimizations as part of a (new) derivation.
2. Use optimizations as input to the python interpreter build. This could either be an optional or default argument, I'm open to either.
3. Output a deterministic, but optimized, python interpreter.

Honestly, I haven't looked enough into the python optimization process to know if this is possible, it just seemed like a best-of-both-worlds scenario.
