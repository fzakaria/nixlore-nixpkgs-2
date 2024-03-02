From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sat, 02 Mar 2024 01:58:46 +0000
Message-ID: <190129.c1974190739@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1974190739
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the churn on this.  I decided to strip this down to the bare minimum and leave reorganisation for other PRs.

I put everything in `dotnetCorePackages.dotnet_8`.  My reasoning for this is:

- It's where all the binary packages live.  I think we should aim to move things under `dotnetPackages` eventually, but that's unrelated.
- I changed my mind about having variants of the top level attributes (e.g. `dotnetPackages_8`), because of the dotnet sdk is meant to support multiple versions in the same tree, and there are now quite a few places using `combinePackages` to do this.

I kept everything in `dotnet_8` rather than trying to `sdk_8_0`, `runtime_8_0`, because they are naturally built as a set.   It contains everything built as part of dotnet/dotnet, dotnet/source-build, VMR, or whatever they call it next week: at least sdk, runtime, aspnetcore-runtime.  I'd like to do the same with the binary packages, but that can wait.

I also got rid of the extra sdk/ directory under dotnet/, because the name was confusing, and I think it fits under dotnet/ as much as the binary package stuff.

I'd love another quick review from anyone who's able, especially @mdarocha since we discussed this naming stuff quite a bit already.
