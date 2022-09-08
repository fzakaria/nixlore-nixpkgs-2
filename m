From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Thu, 08 Sep 2022 07:39:23 +0000
Message-ID: <187359.rc965611412@nixpkgs.nixlore.dev>
In-Reply-To: <187359.patch.259e54c4fd15@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.patch.259e54c4fd15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r965611412
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/update.sh b/pkgs/servers/jellyfin/update.sh
> @@ -1,11 +1,8 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p curl jq common-updater-scripts dotnetCorePackages.sdk_6_0 nuget-to-nix gnused nix coreutils findutils
> +#!nix-shell -i bash -p curl jq common-updater-scripts gnused nix coreutils

This seems to be missing `-I nixpkgs=../../..`?
```suggestion
#!nix-shell -I nixpkgs=../../.. -i bash -p curl jq common-updater-scripts gnused nix coreutils
```
