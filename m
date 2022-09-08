From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Thu, 08 Sep 2022 07:38:37 +0000
Message-ID: <187359.rc965610683@nixpkgs.nixlore.dev>
In-Reply-To: <187359.patch.2d5e7eac07e0@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.patch.2d5e7eac07e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r965610683
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jackett/updater.sh b/pkgs/servers/jackett/updater.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p curl jq common-updater-scripts nuget-to-nix dotnet-sdk_6
> +#!nix-shell -i bash -p curl jq common-updater-scripts

This seems to be missing `-I nixpkgs=../../..`?
```suggestion
#!nix-shell -I nixpkgs=../../.. -i bash -p curl jq common-updater-scripts
```
