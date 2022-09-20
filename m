From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc942: make it work
Date: Tue, 20 Sep 2022 17:05:30 +0000
Message-ID: <191618.c1252647657@nixpkgs.nixlore.dev>
In-Reply-To: <191618@nixpkgs.nixlore.dev>
References: <191618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191618#issuecomment-1252647657
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for working on this! This is much needed. I am a bit weary of just carrying forward all those overrides without being sure if they are all needed/desirable. On the other hand this is probably the smart thing to do.

Me too, I'd love to factor the common ones out into a >=9.2 file but i have no idea how to.

> Currently you are including a breaking change for callCabal2nixWithOptions in this PR was that maybe a mistake?

Only half a mistake; I needed it for a project and didn't want to deal with another branch. It's not breaking as it's backward compatible: I added `callCabal2nixWithOptions'` which lets you configure the source filter for cabal files, which is necessary to use hpack include directives, but `callCabal2nixWithOptions` remains as-is with the same API. If you'd like me to split it into another PR I can do that for you.
