From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question on how to use fetchNuGet
Date: Tue, 18 Jul 2023 13:26:30 +0000
Message-ID: <127855.c1640227843@nixpkgs.nixlore.dev>
In-Reply-To: <127855@nixpkgs.nixlore.dev>
References: <127855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127855#issuecomment-1640227843
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think when you opened this issue it was still a work-in-progress, but `fetchNuGet` currently works fine for its intended purpose: in auto-generated Nix expressions to be imported as e.g. `buildDotnetModule { nugetDeps = ./deps.nix; }`, [as documented here](https://ryantm.github.io/nixpkgs/languages-frameworks/dotnet/#packaging-a-dotnet-application) ([official](https://nixos.org/manual/nixpkgs/stable/#packaging-a-dotnet-application)).

However, that's only for normal NuGet packages. For `dotnetsay` and other .NET tools, you can add them to a project in the usual way: `dotnet new tool-manifest` if absent, then `dotnet tool install dotnetsay`. For `--global`, see #216285.
