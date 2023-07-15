From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.package-list: dont report broken packages to Hackage
Date: Sat, 15 Jul 2023 11:42:05 +0000
Message-ID: <243601.c1636743735@nixpkgs.nixlore.dev>
In-Reply-To: <243601@nixpkgs.nixlore.dev>
References: <243601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243601#issuecomment-1636743735
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent, thank you!

Note, that a lot of packages are not marked broken themselves but are only implicitly broken by one of their dependencies. Compare our broken.yaml, which lists packages which receive the broken flag, with transitive-broken.yaml which contains packages for which we only deactivate the hydra job, so the user sees the real culprit on eval.

If we do this we should hide packages from both lists.
