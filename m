From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xivlauncher: init at 1.0.0.4
Date: Mon, 18 Apr 2022 17:08:14 +0000
Message-ID: <169121.c1101572585@nixpkgs.nixlore.dev>
In-Reply-To: <169121@nixpkgs.nixlore.dev>
References: <169121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169121#issuecomment-1101572585
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran nixpkgs-review on this and got the following results:

Result of `nixpkgs-review pr 169121` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- ArchiSteamFarm
- alttpr-opentracker
- baget
- depotdownloader
- formula
- netcoredbg
- python-language-server
- wasabibackend
- xivlauncher

  9 packages built:

- btcpayserver
- discordchatexporter-cli
- inklecate
- jackett
- nbxplorer
- opentabletdriver
- osu-lazer
- pinta
- ryujinx

---

I also noticed that a decent amount of those failed (such as `depotdownloader`, `netcore-dbg`, etc) with:
```
MSBUILD : error MSB1001: Unknown switch.
Switch: --no-self-contained
```
So it looks like those may need to have an updated version of dotnet or something applied.

---

`ArchiSteamFarm` failed with:
```
Executing dotnetFixupPhase

Builder called die: makeWrapper doesn't understand the arg -p
Backtrace:
169 makeWrapper /nix/store/04pil4bjyxgkgav41n20mh0m9jg92hpj-hook/nix-support/setup-hook
6 wrapDotnetProgram /nix/store/lkrdiz6lj01ykb3ysxzd31yrp7piab0d-dotnet-fixup-hook/nix-support/setup-hook
23 dotnetFixupHook /nix/store/lkrdiz6lj01ykb3ysxzd31yrp7piab0d-dotnet-fixup-hook/nix-support/setup-hook
1373 genericBuild /nix/store/7a7viw9bwgrvj52qdirx1a8rwmc9daxx-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
```
This makes me think that some of those quotes in the hooks may actually be necessary?

---

XIVLauncher itself failed with:
```
Executing dotnetConfigureHook
  Determining projects to restore...
/build/source/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 6.0.3) [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj : error NU1102:   - Found 1 version(s) in /nix/store/kykd1ympg7aflyhlr8iybgp2zwi3mp7m-XIVLauncher-nuget-source/lib [ Nearest version: 6.0.0 ] [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 6.0.3) [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj : error NU1102:   - Found 1 version(s) in /nix/store/kykd1ympg7aflyhlr8iybgp2zwi3mp7m-XIVLauncher-nuget-source/lib [ Nearest version: 6.0.0 ] [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
  Failed to restore /build/source/src/XIVLauncher.Common.Windows/XIVLauncher.Common.Windows.csproj (in 2.08 sec).
/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 6.0.3)
/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102:   - Found 1 version(s) in /nix/store/kykd1ympg7aflyhlr8iybgp2zwi3mp7m-XIVLauncher-nuget-source/lib [ Nearest version: 6.0.0 ]
/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 6.0.3)
/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj : error NU1102:   - Found 1 version(s) in /nix/store/kykd1ympg7aflyhlr8iybgp2zwi3mp7m-XIVLauncher-nuget-source/lib [ Nearest version: 6.0.0 ]
  Failed to restore /build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj (in 1.98 sec).
/build/source/src/XIVLauncher.Common/XIVLauncher.Common.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 6.0.3) [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/src/XIVLauncher.Common/XIVLauncher.Common.csproj : error NU1102:   - Found 1 version(s) in /nix/store/kykd1ympg7aflyhlr8iybgp2zwi3mp7m-XIVLauncher-nuget-source/lib [ Nearest version: 6.0.0 ] [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/src/XIVLauncher.Common/XIVLauncher.Common.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 6.0.3) [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
/build/source/src/XIVLauncher.Common/XIVLauncher.Common.csproj : error NU1102:   - Found 1 version(s) in /nix/store/kykd1ympg7aflyhlr8iybgp2zwi3mp7m-XIVLauncher-nuget-source/lib [ Nearest version: 6.0.0 ] [/build/source/src/XIVLauncher.Core/XIVLauncher.Core.csproj]
  Failed to restore /build/source/src/XIVLauncher.Common/XIVLauncher.Common.csproj (in 35 ms).

```
