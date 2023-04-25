From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] haskellPackages: update stackage and hackage
Date: Tue, 25 Apr 2023 07:47:27 +0000
Message-ID: <227288.c1521316140@nixpkgs.nixlore.dev>
In-Reply-To: <227288@nixpkgs.nixlore.dev>
References: <227288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227288#issuecomment-1521316140
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Sat, 22 Apr 2023, maralorn wrote:

> We can apply a patch (e.g. one disabling the deprecated example), 
> especially if we can fetch them from remotes. We are not huge fans of 
> checking in patches into nixpkgs. You can look for examples using 
> fetchpatch in configuration-common.nix.

I don't know whether patches are the right way to go.

I succeeded to build the examples with GHC-9.4.5 using certain Git commits 
of imported packages. In my cabal.project file I have added

~~~~
source-repository-package
     type: git
     location: https://gitlab.com/rd--/hps
     tag: 7cc3d7b981a71967619dfef24e3f525e58530cf9

source-repository-package
     type: git
     location: https://gitlab.com/rd--/hcg-minus
     tag: e5254e43a5e76ebffbb238e4b7e43114a5be695d

source-repository-package
     type: git
     location: https://gitlab.com/rd--/hmt-base
     tag: d8520843ee3de93b4a8b8bb539116d55360b6f58
~~~~

Then I need some patches in my med-module package. I can release them to 
Hackage. However, the author of hps, hcg-minus, hmt-base says, that those 
packages are deprecated and thus he hesitates to release them to Hackage.

Is it possible to define a Nix-Haskell-package with sources pulled from a 
git commit?


> I don’t know how much you care about those examples. I would probably 
> suggest just disabling them, but I’ll leave it up to you.

My idea was to provide the users with prebuilt executables that are hard 
to build by themselves.
