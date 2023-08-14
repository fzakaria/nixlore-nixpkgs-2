From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix useDotnetFromEnv's DOTNET_ROOT detection
Date: Mon, 14 Aug 2023 15:18:57 +0000
Message-ID: <249091.c1677533265@nixpkgs.nixlore.dev>
In-Reply-To: <249091@nixpkgs.nixlore.dev>
References: <249091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249091#issuecomment-1677533265
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  46 packages built:

- ArchiSteamFarm
- BeatSaberModManager
- alttpr-opentracker
- audiobookshelf
- avalonia-ilspy
- boogie
- btcpayserver
- btcpayserver-altcoins
- certdump
- csharp-ls
- dafny
- denaro
- depotdownloader
- discordchatexporter-cli
- eventstore
- fable
- formula
- fsautocomplete
- galaxy-buds-client
- git-credential-manager
- ilspycmd
- inklecate
- jackett
- jellyfin
- kavita
- marksman
- mqttmultimeter
- msbuild
- nbxplorer
- netcoredbg
- networkminer
- omnisharp-roslyn
- openra
- opentabletdriver
- osu-lazer
- pbm
- pinta
- ps3-disc-dumper
- roslyn
- ryujinx
- scarab
- slskd
- space-station-14-launcher
- tone
- wasabibackend
- xivlauncher

---

This rebuilt quite a few packages, however, the actual packages affected were:

- because of `useDotnetFromEnv`
  - omnisharp-roslyn
  - fsautocomplete
  - everything build with `buildDotnetGlobalTool`
    - csharp-ls
    - fable
    - pbm
- because of not wrapping with `icu` in `combinePackages`
  - BeatSaberModManager
  - space-station-14-launcher
  - fsautocomplete

There should not be a problem with the `icu` change though, as it is included in the build process: [link1](https://github.com/NixOS/nixpkgs/blob/71bf61d89b23ce33bd1334ca670ac20ff21008bb/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L162) [link2](https://github.com/NixOS/nixpkgs/blob/71bf61d89b23ce33bd1334ca670ac20ff21008bb/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix#L35)
