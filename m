From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: General Global DotNet Tools Mechanism
Date: Tue, 30 May 2023 18:02:28 +0000
Message-ID: <216285.c1568851916@nixpkgs.nixlore.dev>
In-Reply-To: <216285@nixpkgs.nixlore.dev>
References: <216285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216285#issuecomment-1568851916
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made https://github.com/NixOS/nixpkgs/pull/235041 with a potential implementation.

Keep in mind that from what I investigated, dotnet tools are no different to standard dotnet binaries apart from some special NuGet packaging - see `fsautocomplete`, which can be build from source with standard `buildDotnetModule`. So I feel like the whole `combineTools` dance (similar to python's `withPackages`) is unnecessary in this case, since every tool can have a reference to a runtime it works best with.

For those tools that are unfree or too hard to compile from source, I made a `buildDotnetGlobalTool` helper, that consolidates what the PRs to package `pbm` and `fable` attempted into a single function.
