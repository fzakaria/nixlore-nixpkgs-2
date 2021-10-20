From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-vis: Disable library profiling
Date: Wed, 20 Oct 2021 23:00:26 +0000
Message-ID: <142425.c948098637@nixpkgs.nixlore.dev>
In-Reply-To: <142425@nixpkgs.nixlore.dev>
References: <142425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142425#issuecomment-948098637
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I understand the problem is caused by the fact that `ghc-vis` is a library but functions as an executable, one that needs `dot` (provided by `graphviz`) at runtime. Including `graphviz` in my shell works around the issue.

Probably doing `wrapProgram "$out/bin/ghc-vis" --prefix ":" "${lib.getBin graphviz}/bin"` in `postInstall`.
