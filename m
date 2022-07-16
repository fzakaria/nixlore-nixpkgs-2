From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet ecosystem: fix cross compilation
Date: Sat, 16 Jul 2022 10:36:27 +0000
Message-ID: <173889.c1186147716@nixpkgs.nixlore.dev>
In-Reply-To: <173889@nixpkgs.nixlore.dev>
References: <173889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173889#issuecomment-1186147716
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review output on x86_64-linux:

error: builder for '/nix/store/nz99j0m20azy1xk3h2p391g1gzhkd7gg-netcoredbg-2.0.0-895.drv' failed with exit code 2;
       last 10 log lines:
       >    at System.Globalization.CultureInfo.get_CurrentUICulture()
       >    at System.TimeZoneInfo.GetUtcStandardDisplayName()
       >    at System.TimeZoneInfo.CreateUtcTimeZone()
       >    at System.TimeZoneInfo..cctor()
       >    at System.DateTime.get_Now()
       >    at Microsoft.DotNet.Cli.Program.Main(System.String[])
       > Subprocess aborted
       > make[2]: *** [src/CMakeFiles/netcoredbg.dir/build.make:86: src/generrmsg/generrmsg.csproj] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:226: src/CMakeFiles/netcoredbg.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
       For full logs, run 'nix log /nix/store/nz99j0m20azy1xk3h2p391g1gzhkd7gg-netcoredbg-2.0.0-895.drv'.
error: 1 dependencies of derivation '/nix/store/32l77a57p9xn1i24823h45ljafxhyzz2-netcoredbg-2.0.0-895.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z1ddfryxv3iq0gaqr7vz3q49rgjibn67-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/173889

1 package blacklisted:
tests.writers

1 package failed to build:
netcoredbg

39 packages built:
ArchiSteamFarm alttpr-opentracker azure-functions-core-tools baget btcpayserver depotdownloader discordchatexporter-cli dotnet-aspnetcore dotnet-runtime dotnet-sdk dotnet-sdk_3 dotnet-sdk_5 dotnetCorePackages.aspnetcore_3_1 dotnetCorePackages.aspnetcore_5_0 dotnetCorePackages.runtime_3_1 dotnetCorePackages.runtime_5_0 eventstore formula github-runner inklecate jackett jellyfin jetbrains.rider msbuild nbxplorer omnisharp-roslyn opentabletdriver osu-lazer pinta pre-commit prowlarr python-language-server radarr roslyn ryujinx vscode-extensions.ms-vsliveshare.vsliveshare wasabibackend wasabiwallet xivlauncher


After that it fails due to unfree packages.

First build fail probably same as: https://github.com/NixOS/nixpkgs/pull/181497#pullrequestreview-1039538365
