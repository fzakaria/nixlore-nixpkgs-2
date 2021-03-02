From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Tue, 02 Mar 2021 06:37:56 +0000
Message-ID: <113932.c788656185@nixpkgs.nixlore.dev>
In-Reply-To: <113932@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#issuecomment-788656185
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is a mass-rebuild because of #110474 -- it added `fish` as a `checkInput`, which means everything that depends on `python3Packages.virtualenv` also depends on `fish`. I've opened https://github.com/NixOS/nixpkgs/pull/114818 to address this. I asked if it would be possible to fast-track that to `staging-next` so that when it next gets merged into master, you can just rebase this PR and (hopefully) see a much smaller number of rebuilds.
