From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Sat, 25 Mar 2023 13:44:01 +0000
Message-ID: <206763.c1483829167@nixpkgs.nixlore.dev>
In-Reply-To: <206763@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#issuecomment-1483829167
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I acted on @apfelkuchen6's comment, now the expected version must be declared explicitly, and an `assert` prevents from evaluating `texlive.bin` and `texlive.combine(d?)` if there is a mismatch. I'd prefer that the packages themselves do not evaluate, but I am worried about adding performance issues, and the current approach is definitely good enough for OfBorg to stop a PR in its tracks right away.
