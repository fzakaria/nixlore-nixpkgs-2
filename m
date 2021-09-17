From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Fri, 17 Sep 2021 09:40:06 +0000
Message-ID: <128749.c921658164@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-921658164
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have we considered the old `haskellPackages`-like workflow?

 - contributors submit changes to the config file only
 - update automation runs on a branch `node-updates` (like `haskell-updates`)
 - hydra builds it and runs the relevant tests
 - merge weekly

This is the old workflow though. Nowadays contributors do generate the exprs, because it's fast, but `haskellPackages` has done without that for a long time.
For this to be feasible on node, contributors would have to run with a minimal config file which is sufficient for their package only, so they can regenerate the expressions and test in a reasonable amount of time.

It does avoid the technical issues.
