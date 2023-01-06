From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_7.0: 7.0.100 -> 7.0.101
Date: Fri, 06 Jan 2023 22:27:38 +0000
Message-ID: <206768.c1374206318@nixpkgs.nixlore.dev>
In-Reply-To: <206768@nixpkgs.nixlore.dev>
References: <206768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206768#issuecomment-1374206318
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `BeatSaberModManager` fails to builds for me on x86_64 linux and aarch64-linux, but this sounds too important to let that stop us.
> 
> 
> 
> ```
> 
> Executing dotnetConfigureHook
> 
>   Determining projects to restore...
> 
> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Ref with version (= 6.0.12) [/build/source/BeatSaberModManager.sln]
> 
> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102:   - Found 2 version(s) in /nix/store/wlpaq8i4q4wqh4j2lhp0c1md7grpfrxk-BeatSaberModManager-0.0.4-nuget-source/lib [ Nearest version: 7.0.1 ] [/build/source/BeatSaberModManager.sln]
> 
> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.linux-x64 with version (= 6.0.12) [/build/source/BeatSaberModManager.sln]
> 
> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102:   - Found 2 version(s) in /nix/store/wlpaq8i4q4wqh4j2lhp0c1md7grpfrxk-BeatSaberModManager-0.0.4-nuget-source/lib [ Nearest version: 7.0.1 ] [/build/source/BeatSaberModManager.sln]
> 
> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Ref with version (= 6.0.12) [/build/source/BeatSaberModManager.sln]
> 
> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102:   - Found 2 version(s) in /nix/store/wlpaq8i4q4wqh4j2lhp0c1md7grpfrxk-BeatSaberModManager-0.0.4-nuget-source/lib [ Nearest version: 7.0.1 ] [/build/source/BeatSaberModManager.sln]
> 
> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.linux-x64 with version (= 6.0.12) [/build/source/BeatSaberModManager.sln]
> 
> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102:   - Found 2 version(s) in /nix/store/wlpaq8i4q4wqh4j2lhp0c1md7grpfrxk-BeatSaberModManager-0.0.4-nuget-source/lib [ Nearest version: 7.0.1 ] [/build/source/BeatSaberModManager.sln]
> 
> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 6.0.12) [/build/source/BeatSaberModManager.sln]
> 
> /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj : error NU1102:   - Found 2 version(s) in /nix/store/wlpaq8i4q4wqh4j2lhp0c1md7grpfrxk-BeatSaberModManager-0.0.4-nuget-source/lib [ Nearest version: 7.0.1 ] [/build/source/BeatSaberModManager.sln]
> 
>   Failed to restore /build/source/BSIPA-Linux/IPA-lib/IPA-lib.csproj (in 199 ms).
> 
>   Restored /build/source/BeatSaberModManager/BeatSaberModManager.csproj (in 10.54 sec).
> 
> ```

This looks like an error in the package definition - it probably does not define net6, but uses the default value. Most probably unrelated to this change and must have been failing for a while. Make an issue maybe.
