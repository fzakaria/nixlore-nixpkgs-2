From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk: 6.0.410 -> 6.0.411, dotnet-sdk_7: 7.0.304 -> 7.0.305
Date: Fri, 23 Jun 2023 20:54:17 +0000
Message-ID: <239426.c1604951822@nixpkgs.nixlore.dev>
In-Reply-To: <239426@nixpkgs.nixlore.dev>
References: <239426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239426#issuecomment-1604951822
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What led you to update the space-station-14-launcher deps, and how did you do it?  I ask because I'm currently writing a helper to run all the `fetch-deps`.

I updated this package because it is currently dependent on dotnet-specific nuget packages defined in deps.nix.

This was fixed for all packages in https://github.com/NixOS/nixpkgs/pull/181512, but this package errors out since it depends on multiple SDK versions, and only one was specified in `buildDotnetModule`.

Overall `fetch-deps` for a package should only be called when that specific package is updated and it's dependencies change, so I don't see much value in a script to globally run fetch-deps for all packages.

More valuable would be adding a dependency check step to `buildDotnetModule`, checking if the given nugetDeps don't contain any dotnet version-specific dependencies (defined in the `dotnet-sdk` package definition). This would help avoid bugs like the one with `space-station-14-launcher`, and keep the process of updating dotnet sdk packages easy and fast.
