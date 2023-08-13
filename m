From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: adding runtimeId to hooks for fsproj
Date: Sun, 13 Aug 2023 06:57:01 +0000
Message-ID: <248650.c1676255730@nixpkgs.nixlore.dev>
In-Reply-To: <248650@nixpkgs.nixlore.dev>
References: <248650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248650#issuecomment-1676255730
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` fails for `audiobookshelf avalonia-ilspy pinta tone` packages with following output 

```

error: builder for '/nix/store/laivfani6ngkr9nwblznpas72j63bgh1-Pinta-2.1.1.drv' failed with exit code 1;
       last 10 log lines:
       >
       > Time Elapsed 00:00:05.17
       > Finished dotnetBuildHook
       > glibPreInstallPhase
       > glibPreInstallPhase
       > glibPreInstallPhase
       > installing
       > Executing dotnetInstallHook
       > MSBuild version 17.6.8+c70978d4d for .NET
       > /nix/store/igwf7hm6cjdcl0mac0n2rpmq47ssil6k-dotnet-sdk-7.0.306/sdk/7.0.306/Sdks/Microsoft.NET.Sdk/targets/Microsoft.PackageDependencyResolution.targets(266,5): error NETSDK1047: Assets file '/build/source/Pinta/obj/project.assets.json' doesn't have a target for 'net7.0/linux-x64'. Ensure that restore has run and that you have included 'net7.0' in the TargetFrameworks for your project. You may also need to include 'linux-x64' in your project's RuntimeIdentifiers. [/build/source/Pinta/Pinta.csproj]
       For full logs, run 'nix log /nix/store/laivfani6ngkr9nwblznpas72j63bgh1-Pinta-2.1.1.drv'.
error: builder for '/nix/store/r3cwqn8lpkpbjq9r7377dgvrypbnc98z-avalonia-ilspy-7.2-rc.drv' failed with exit code 1;
       last 10 log lines:
       >     libc.musl-x86_64.so.1 -> not found!
       > setting RPATH to: /nix/store/jlkh099qcdd2j919h2y217w3xgfss6q0-fontconfig-2.14.2-lib/lib
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/lfry20i7schbnk3yxbw9c66gjfmxzcrc-avalonia-ilspy-7.2-rc/lib/avalonia-ilspy/runtimes/linux-musl-x64/native/libHarfBuzzSharp.so
       > error: auto-patchelf could not satisfy dependency libc.musl-x86_64.so.1 wanted by /nix/store/lfry20i7schbnk3yxbw9c66gjfmxzcrc-avalonia-ilspy-7.2-rc/lib/avalonia-ilspy/runtimes/linux-musl-x64/native/libSkiaSharp.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       > /nix/store/nfcsib9abh3qf6k30401sw7aw5vhi06v-stdenv-linux/setup: line 87: pop_var_context: head of shell_variables not a function context
       > /nix/store/nfcsib9abh3qf6k30401sw7aw5vhi06v-stdenv-linux/setup: line 1459: pop_var_context: head of shell_variables not a function context
       > /nix/store/nfcsib9abh3qf6k30401sw7aw5vhi06v-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/r3cwqn8lpkpbjq9r7377dgvrypbnc98z-avalonia-ilspy-7.2-rc.drv'.
error: builder for '/nix/store/l5sgqklsamjlva1g40sk7svwkzfck6wv-tone-0.1.5.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/tone/Metadata/Taggers/CoverTagger.cs(71,57): warning CS0618: 'IFileInfoFactory.FromFileName(string)' is obsolete: 'Use `IFileInfoFactory.New(string)` instead' [/build/source/tone/tone.csproj]
       >     30 Warning(s)
       >     0 Error(s)
       >
       > Time Elapsed 00:00:10.01
       > Finished dotnetBuildHook
       > installing
       > Executing dotnetInstallHook
       > MSBuild version 17.3.2+561848881 for .NET
       > /nix/store/hd5wbpg5b70rwyqmhd818mp14lihis1b-dotnet-sdk-6.0.412/sdk/6.0.412/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Publish.targets(293,5): error NETSDK1094: Unable to optimize assemblies for performance: a valid runtime package was not found. Either set the PublishReadyToRun property to false, or use a supported runtime identifier when publishing. [/build/source/tone/tone.csproj]
       For full logs, run 'nix log /nix/store/l5sgqklsamjlva1g40sk7svwkzfck6wv-tone-0.1.5.drv'.
error: 1 dependencies of derivation '/nix/store/r7rzn7hgqkvd2z6sfs7j7ry3d6q8r278-audiobookshelf-2.3.3.drv' failed to build
[2/209/223 built (3 failed), 1/746/753 copied (12291.2/13135.1 MiB), 7264.7/8087.7 MiB DL] building ryujinerror: 4 dependencies of derivation '/nix/store/w00pzamk4xasfvsy83sj2jbias0lf3cp-review-shell.drv' failed to build
4 packages failed to build:
audiobookshelf avalonia-ilspy pinta tone

42 packages built:
ArchiSteamFarm BeatSaberModManager CertDump alttpr-opentracker boogie btcpayserver btcpayserver-altcoins csharp-ls dafny denaro depotdownloader discordchatexporter-cli eventstore fable formula fsautocomplete galaxy-buds-client git-credential-manager ilspycmd inklecate jackett jellyfin kavita marksman mqttmultimeter msbuild nbxplorer netcoredbg networkminer omnisharp-roslyn openra opentabletdriver osu-lazer pbm ps3-disc-dumper roslyn ryujinx scarab slskd space-station-14-launcher wasabibackend xivlauncher
```
