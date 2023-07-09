From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Sun, 09 Jul 2023 19:57:22 +0000
Message-ID: <225503.c1627809869@nixpkgs.nixlore.dev>
In-Reply-To: <225503@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#issuecomment-1627809869
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this PR is now complete and ready for review, but NOT FOR MERGE: it relies on #242118 (easy to merge) and #240997 (needs somebody running nixpkgs-review on Linux, to check for breakages).

Unfortunately the hit on evaluation is quite visible: on my machine, scheme-full takes 4.3s instead of 3.5s. Maintenance is also more demanding given the amount of overrides needed, but `tests.texlive.binaries` makes it easy to catch regressions or new dependencies, so hopefully it won't be an issue in the long term.

On the other hand the benefits are quite substantial: only three binaries out of about 430 fail, most work even standalone (without combine) and we get man pages. I suggest we merge anyway, after changes and refactoring, if you have suggestions.

Notes: the last commits remove Ghostscript from texlive.combine. It should never have been there, but I am sure some people rely on it, so it counts as a breaking change.
