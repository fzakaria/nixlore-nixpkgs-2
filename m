From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Tue, 20 Jun 2023 15:28:26 +0000
Message-ID: <235041.c1599017725@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#issuecomment-1599017725
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied the fixes sugested by @raphaelr.

I think I agree with @corngood, we don't need a special prefix for .NET tools, they behave in every way like standard CLI applications.

Regarding @WhiteBlackGoose, I decided to implement logic similar to what's currently in the `omnisharp-roslyn` package: if `dotnet` is installed in the environment, use that to run the tool (by setting `DOTNET_ROOT` etc.), otherwise use a default fallback (that can be defined per-package based on what works best etc.).

This matches up pretty well with behavior on other Linux systems - the tools execute using the user's installed .NET versions, with the added benefit of also working standalone with a fallback. This allows packages like ie. `dotnet-interactive` to work on different SDK versions than just the one defined in the package, as expected - you just need to install the other SDK into the environment.

Anyway, I marked the PR ready for review, since I consider it done and ready to merge. Still, let me know what you think about this design.
