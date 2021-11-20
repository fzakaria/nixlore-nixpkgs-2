From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Sat, 20 Nov 2021 12:03:52 +0000
Message-ID: <145542.c974640084@nixpkgs.nixlore.dev>
In-Reply-To: <145542@nixpkgs.nixlore.dev>
References: <145542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145542#issuecomment-974640084
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That means the version of dotnet in nixpkgs got changed, causing it to want to restore different versions of deps than we have pinned (https://github.com/NixOS/nixpkgs/pull/142468). Regenerating the lockfile should fix it, this is sadly one of the downsides of the dotnet ecosystem in nix.  

A dependency fetching script should probably be apart of `buildDotnetModule`, exposed through `passthru`. That way we could create a script to refetch deps for all applications using it, as it's a bit of a manual process now.
