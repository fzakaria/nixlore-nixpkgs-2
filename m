From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice pulls in a number of build dependencies
Date: Fri, 07 Apr 2023 14:58:46 +0000
Message-ID: <224801.c1500364080@nixpkgs.nixlore.dev>
In-Reply-To: <224801@nixpkgs.nixlore.dev>
References: <224801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224801#issuecomment-1500364080
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status: stupid questions. 

Catch: I care nothing about KDE, or any DE, so I have negative amount of clue what is fragile and what is easy/hard to test. I just see a pretty generic issue and want to make sure we figure out the true requirements.

Is it easy to maintain two lists of also-runtime and buildtime-only Qt dependencies? In the sense of churn, and in the sense of missing something in runtime dependencies with a «does it run, create a document, open a menu» test still passing but real use sometimes failing.

Is it a good idea to do the following?

1. `$out/nix-support/kde-deps` is created as a symlink to a join of buildtime deps.
2. Build as now, but use the symlink as the passed path.
3. Replace the symlink with a link to the join of only the runtime deps.
