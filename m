From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Thu, 28 Oct 2021 16:09:07 +0000
Message-ID: <138407.c953991865@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#issuecomment-953991865
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should do a meet for a stable maintenance policy and discuss in what way to go forward? In the meantime I've had another idea, thus giving us three options:

1. Do nothing and don't touch set after branch-off, maybe add a dedicated file for backports.
2. Freeze the entire package set as in this PR (low maintenance effort)
3. Keep using (and updating the set according to) a stackage LTS resolver (which guarantees no breaking changes (?)) and freeze all hackage packages not pinned by stackage (high-ish maintenance effort since we need to check that hackage keeps working with the stackage snapshot).

Then there are the unsolved questions around versioned attributes which would affect both option 2 and 3.
