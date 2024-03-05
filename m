From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Tue, 05 Mar 2024 00:37:55 +0000
Message-ID: <190129.c1977734467@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1977734467
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think my inclination would be to:

1. commit this PR, which just adds `dotnetCorePackages.dotnet_8`
2. make a wrapper for the binary packages called `dotnetCorePackages.dotnet_8-bin`, and keep all the aliases pointing at something equivalent (e.g. `dotnet-sdk_8 -> dotnetCorePackages.dotnet_8-bin.sdk`) (WIP at #286134)
4. wherever possible in nixpkgs build with the source-built sdk (TODO)
5. investigate building newer SDKs from source?

So in the short-term we'd maintain both 8.0.1xx source builds, and 8.0.Yxx binary builds.

I've also been maintaining a PR for .net 9 preview 1 #290636 , which will be ready to go after this one gets merged.

I think I'll give this PR another day or so for feedback and then merge it if there are no objections.  Then I'll update #286134 with a proposal for (2).
