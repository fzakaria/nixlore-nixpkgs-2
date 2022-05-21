From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] haskellPackages: update stackage and hackage
Date: Sat, 21 May 2022 09:50:50 +0000
Message-ID: <173800.c1133590752@nixpkgs.nixlore.dev>
In-Reply-To: <173800@nixpkgs.nixlore.dev>
References: <173800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173800#issuecomment-1133590752
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `spago` is now broken.  It appears that there is a new version of one of its dependencies: `bower-json-1.1.0.0`.  `bower-json-1.1.0.0` only works with `>= aeson-2.0`.  But I believe `spago` only works with `< aeson-2.0`.  There are two ways I can see to fix this:

1. Generate `bower-json_1_0_0_1` (which works with `< aeson-2.0`) here in Nixpkgs and override `spago` to use it.
2. Send a PR to `spago` getting it compatible with `bower-json-1.1.0.0` (and `>= aeson-2.0`?) and then apply that patch here in Nixpkgs.

I'm not sure I'll have time to do either of these this week, but if someone is interested in looking at this, I'd happy to review a PR.

If no one takes a look at this over the next week or so, feel free to mark `spago` and `haskellPackages.spago` broken.
