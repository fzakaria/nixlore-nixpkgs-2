From: "YarekTyshchenko" <YarekTyshchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JetBrains: 2023.1.4 -> 2023.2
Date: Sun, 13 Aug 2023 07:29:48 +0000
Message-ID: <248795.c1676264255@nixpkgs.nixlore.dev>
In-Reply-To: <248795@nixpkgs.nixlore.dev>
References: <248795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248795#issuecomment-1676264255
X-GitHub-Login: YarekTyshchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dritter, @raphaelr, @tymscar I assume you're interested in maintaining Rider on NixOs. Have either of you figured out how to make it detect dotnet without symlinking the combined dir into `/opt/dotnet`? I thought it might be looking at `DOTNET_ROOT` env var, but it isn't.

~~Even with the symlink rider doesn't run the project properly:
`dotnet --info` does look alright though.~~
Edit: Looks like I wasn't installing dotnet properly, the correct incantation is in the docs: `(with dotnetCorePackages; combinePackages [ sdk_7_0 aspnetcore_7_0 ]);` both sdk and aspnetcore are required for me. The first bit of the comment is still a problem though

This page explains all the gubbins required https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-environment-variables#net-sdk-and-cli-environment-variables
