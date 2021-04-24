From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Sat, 24 Apr 2021 23:21:56 +0000
Message-ID: <119719.r644070811@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#pullrequestreview-644070811
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm grateful for someone more stubborn than me also attempting to package this piece of unfortunately made-difficult-to-package-by-upstream software :grimacing:. I've been trying to do this myself since quite a while, but never managed to finish it, thanks for being more disciplined.

Through my endeavours I learned some details of that software stack though, leading to the bunch of questions, comments on a matter of taste, but also serious concerns I made.

Some additional thoughts:

Feel free to add me as a maintainer for all things seafile, as shared maintainership decreases the burden. Once I've added mysql support I am planning to actually use this myself as well.
I've had the impression so far that a lot of seafile relies on a certain, semi-documented directory structure given in the distributed binaries. Did you manage to get around that hierarchy, or how does this work in my approach? I tried to package all components [according to the structure used by upstream](https://git.orlives.de/schmittlauch/nixos-seafile-overlay/src/branch/mainline/seafile-server/default.nix#L136) and haven't found anything similar in your code.
One important thing I'd consider to be a blocker if not considered already is how to handle update migrations. Do you already have an idea how to handle version updates, their db migrations and other modifications? Upstream's imperative approach is to look step-wise manually execute all  `upgrade/upgrade_<version>_<version+1>.sh` scripts to get from an old version to the current one. As with NixOS the installation of a new version is not always a concise, deliberate thing, this needs to be automated. My idea is to persist the version reflecting the data state (e.g. db schema), compare that with the version of the installed nixpkg and, if necessary, parse the version number to step-wise execute all necessary update scripts in order to bring the data schema, settings, and everything else to the newest version. An important thing to consider is that this needs to work even when skipping versions in-between.
