From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: General Global DotNet Tools Mechanism
Date: Tue, 14 Feb 2023 13:22:20 +0000
Message-ID: <216285.c1429742079@nixpkgs.nixlore.dev>
In-Reply-To: <216285@nixpkgs.nixlore.dev>
References: <216285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216285#issuecomment-1429742079
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @WhiteBlackGoose . When I made my attempt for packaging fsautocomplete to nixpkgs, I was trying to do two things:

1) Follow the original process of dotnet tool installation - that's why I have `dotnet install` call at the buildPhase [here](https://github.com/NixOS/nixpkgs/pull/206407/files#diff-69bf07ba396f29db20fd59dc6d948cf3a2df477209cf800d121d323af0d616bcR34)

2) Re-use already existing in nixpkgs dotnet packaging code

Your approach with simple unpacking and reference of main tool's dll might work equally well, because of [current design choice for tools nupkgs to be "fat"](https://github.com/dotnet/sdk/issues/9103). However, [dotnet install still creates a temporary csproj for some reason](https://github.com/dotnet/sdk/blob/main/src/Cli/dotnet/ToolPackage/ToolPackageInstaller.cs).

I'm not knowledgeable enough of dotnet&nixpkgs to really approve or disapprove your suggestion, you should ask @IvarWithoutBones and other folks for that :slightly_smiling_face: But here are my thoughts: having a short package declaration syntax and a separate attrset for dotnet tools is a good idea, I like that. What I don't like is the current shape of said attrset. I think we have camelCase for variables most of the time, so it should be `binName`, `nugetName`, `dllName`. If a nuget name and a dll name are the same as the bin name, it should be possible to omit them by using optional args. Also, buildDotnetModule currently have an argument `runtimeId`, which I think is equivalent to your `arch` attribute, so it should be called equally in both places.

(P.S. Did fsautocomplete work for you in the end? Because I got hit by [this bug](https://github.com/fsharp/FsAutoComplete/issues/1006#issuecomment-1427108408) in fsautocomplete itself, and that's why I haven't pushed my PR to nixpkgs yet)
