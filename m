From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Fri, 05 Nov 2021 14:45:41 +0000
Message-ID: <144424.rc743724326@nixpkgs.nixlore.dev>
In-Reply-To: <144424.patch.c58d51d6f6be@nixpkgs.nixlore.dev>
References: <144424@nixpkgs.nixlore.dev> <144424.patch.c58d51d6f6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144424#discussion_r743724326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/updater.sh b/pkgs/applications/misc/ArchiSteamFarm/updater.sh
> @@ -0,0 +1,34 @@
> [...]
> +
> +mkdir ./nuget_pkgs
> +dotnet restore ArchiSteamFarm.sln --packages ./nuget_pkgs
> +
> +nuget-to-nix ./nuget_pkgs > "$deps_file"
> +
> +popd
> +rm -r "$src"

This should be a trap to not leave tmp files behind in case of an error.
