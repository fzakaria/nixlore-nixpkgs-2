From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Mon, 28 Jul 2025 08:20:42 +0000
Message-ID: <207187.c3126088198@nixpkgs.nixlore.dev>
In-Reply-To: <207187@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#issuecomment-3126088198
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether this is the right approach.
With the built-in assertions PR, we learned that triggering the checks is a fine art (to put it simplistically).
By adding a `checkAndWarn` function to submodules, we make it very tempting to trigger it too early, which will lead to infinite recursions.
So I think the plan should be:
1. Merge https://github.com/NixOS/nixpkgs/pull/391544
2. Implement functionality akin to https://github.com/NixOS/nixpkgs/pull/97023 but with better control of when and where the triggering happens (as late as possible)
3. Play around with it and document the patterns that work and the ones that don't.
