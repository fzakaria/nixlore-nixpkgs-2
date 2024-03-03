From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Sun, 03 Mar 2024 18:11:14 +0000
Message-ID: <190129.c1975249108@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1975249108
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now have binary packages in nixpkgs for runtime 8.0.2 + sdk 8.0.201, but this PR builds sdk 8.0.102 from source, and uses the binary packages to bootstrap.  As the documentation indicates, sdk 102 won't build on sdk 201.

https://github.com/dotnet/source-build/blob/main/Documentation/planning/multi-sdk-band-support.md

Indicates that there should be a 8.0.2xx branch (and presumably a 8.0.201 tag) in dotnet/dotnet, but it doesn't seem to exist.

They also say:

> Just like the development repositories, the VMR will have a release branch for every feature band (e.g. release/8.0.1xx).

And e.g. dotnet/sdk _does_ have a release/8.0.2xx branch.

@omajid Do you happen to know what's up with this?  I'll should probably ask on dotnet/source-build, but I feel like I'm missing something obvious. 

Edit: for now I've worked around this by pinning 8.0.102 as the bootstrap sdk.

Edit2: I found some threads about the source release situation, e.g.

https://github.com/dotnet/source-build/discussions/3524

Source builds for 8.0.2xx and future feature bands are not yet available.  They are aiming at .net 9 apparently.
