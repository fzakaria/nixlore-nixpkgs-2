From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/57] Backport 21.05 emacs pkgs updates
Date: Fri, 13 Aug 2021 15:42:26 +0000
Message-ID: <133695.c898552564@nixpkgs.nixlore.dev>
In-Reply-To: <133695@nixpkgs.nixlore.dev>
References: <133695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133695#issuecomment-898552564
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That'ts quite a lot of changes just to fix magit. Is there a way of just backporting the fix?

The initial motivation was fixing Magit, but after looking at al the changes that had gone into master after the creation of the release branch I decided for cherry-picking all these changes because:

- it would be more work to extract just Magit and its dependencies, mainly because some of the transitive dependencies might need updating
- doing the above and/or picking only a few commits _could_ make harder to backport other updates/fixes in the future
- there are other important fixes, like making the `overrideScope` work

The only commit that worries me is the one changing the build phases, it is tree wide, but not including it could make backporting harder in the future. Alternatively, I could modify that commit to leave only the changes that affect the Emacs packages, or even remove it completely.
