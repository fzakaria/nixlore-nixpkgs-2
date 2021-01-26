From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test whether all agda packages build on CI
Date: Tue, 26 Jan 2021 12:12:45 +0000
Message-ID: <98209.c767503224@nixpkgs.nixlore.dev>
In-Reply-To: <98209@nixpkgs.nixlore.dev>
References: <98209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98209#issuecomment-767503224
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > The tests for every package would test if every other package compiled.
> > 
> > 
> > Which is fine because compiled packages are cached, I guess?
> 
> The tests are not very specific then, though. If one library breaks, then _all_ agda packages' tests fail. It would be cool if the test would be like `agdaWithPackages [ self ]`, but that would need some recursion somewhere, and I'm not sure where.

You could change the filter to only include packages which have the package itself as a build input
