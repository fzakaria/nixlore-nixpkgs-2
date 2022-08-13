From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trivial-builders.nix: Add input argument `passthru` to makeSetupHook
Date: Sat, 13 Aug 2022 09:43:49 +0000
Message-ID: <186323.c1214110003@nixpkgs.nixlore.dev>
In-Reply-To: <186323@nixpkgs.nixlore.dev>
References: <186323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186323#issuecomment-1214110003
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I didn't expect a mass rebuild, but like you say, I've changed the outcome of `lib.optionalString (substitutions != {})`.


> To deprecate the `substitutions.passthru`, we'll have to correct all the hooks using such pattern.

That's what I did.
`wrapGAppsHook` is the only one for which builder changes. I've checked that the hook script does not rely on unspecified variables to be substituted, so this change should not pose a problem.

I'll change the branch to staging.
