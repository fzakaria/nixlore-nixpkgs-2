From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Fri, 29 Jul 2022 22:49:22 +0000
Message-ID: <182409.c1200009108@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1200009108
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ok so @mdarocha I've realized that the way we build this breaks .NET 7 compatibility so I'll be changing it to download the zip from releases if that's ok with you

Hmm, I would consider going from a source build to a zip release a regression. It would be better if we figure out the problem with the build. 

Is it due to building it with .NET 6? If so, I would prefer blocking this update until .NET 7 releases, or just merging this update without .NET 7 support, at least until we have this version in nixpkgs. This would probably make this PR dependant on this PR: https://github.com/NixOS/nixpkgs/pull/169371
