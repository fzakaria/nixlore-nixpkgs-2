From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotNet: don't pin openssl_1_1
Date: Mon, 06 Feb 2023 10:07:26 +0000
Message-ID: <214843.r1284894458@nixpkgs.nixlore.dev>
In-Reply-To: <214843@nixpkgs.nixlore.dev>
References: <214843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214843#pullrequestreview-1284894458
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214843` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.writers

  3 packages failed to build:

- BeatSaberModManager
- baget
- python-language-server

  48 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- azure-functions-core-tools
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- commitizen
- denaro
- depotdownloader
- discordchatexporter-cli
- dotnet-aspnetcore (dotnet-aspnetcore_6 ,dotnetCorePackages.aspnetcore_6_0)
- dotnet-aspnetcore_3 (dotnetCorePackages.aspnetcore_3_1)
- dotnet-aspnetcore_7 (dotnetCorePackages.aspnetcore_7_0)
- dotnet-runtime (dotnet-runtime_6 ,dotnetCorePackages.runtime_6_0)
- dotnet-runtime_3 (dotnetCorePackages.runtime_3_1)
- dotnet-runtime_7 (dotnetCorePackages.runtime_7_0)
- dotnet-sdk (dotnet-sdk_6 ,dotnetCorePackages.sdk_6_0)
- dotnet-sdk_3 (dotnetCorePackages.sdk_3_1)
- dotnet-sdk_7 (dotnetCorePackages.sdk_7_0)
- eventstore
- formula
- galaxy-buds-client
- github-runner
- inklecate
- jackett
- jellyfin
- jetbrains.rider
- lidarr
- marksman
- msbuild
- nbxplorer
- netcoredbg
- nuget-to-nix
- omnisharp-roslyn
- opentabletdriver
- osu-lazer
- pinta
- pre-commit
- prowlarr
- ps3-disc-dumper
- radarr
- roslyn
- ryujinx
- scarab
- vscode-extensions.ms-vsliveshare.vsliveshare
- wasabibackend
- wasabiwallet
- xivlauncher

----

BeatSaberModManager is already broken on master, baget and python-language-server are .NET core 3.1 packages (which is EOL upstream, but still used in nixpkgs). So I think .NET Core 3.1 requires OpenSSL 1.1, unless we can safely unpin it.
