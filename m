From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk_7: 7.0.102 -> 7.0.201
Date: Sun, 12 Mar 2023 18:06:58 +0000
Message-ID: <219205.c1465262468@nixpkgs.nixlore.dev>
In-Reply-To: <219205@nixpkgs.nixlore.dev>
References: <219205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219205#issuecomment-1465262468
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The depedencies updated should be included implicitly by buildDotnetModule.
> 
> Yes, but BeatSaberModManager is a .NET 7 project so we build it with dotnet-sdk_7. However, it depends on a .NET 6 library ([BSIPA-Linux](https://github.com/geefr/BSIPA-Linux/blob/81788f58b75f0510a2c534ebe34f11827e167e07/IPA-lib/IPA-lib.csproj)).
> 
> Because of this BSMM depends on some packages twice... For example, it depends on `Microsoft.NETCore.App.Ref` 6.0.14 _and_ 7.0.3.
> 
> This problem should be solvable by improving buildDotnetModule. In theory setting `dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 ]` _should_ work and do the right thing, but it currently doesn't because the thing returned by dotnetCorePackages.combinePackages (a wrapper around `buildEnv`) lacks the neccessary metadata for buildDotnetModule to work...
> 
> An alternative would be to patch [this line](https://github.com/geefr/BSIPA-Linux/blob/81788f58b75f0510a2c534ebe34f11827e167e07/IPA-lib/IPA-lib.csproj#L5) (from net6.0 to net7.0) in patchPhase, but it's a bit unsafe because there are breaking changes between major .NET versions.
> 
> Or patch the nuget-to-nix script that generates deps.nix to ignore the version when checking if it should download a package. So that it wouldn't attempt to download version 6 of a package if and only if the same version or higher is already part of dotnet-sdk.

Thanks for the info, I'll attempt a fix for that.
