From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Thu, 08 Sep 2022 19:14:16 +0000
Message-ID: <187359.rc966333266@nixpkgs.nixlore.dev>
In-Reply-To: <187359.rc965607996@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.rc965607996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r966333266
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/updater.sh b/pkgs/development/tools/omnisharp-roslyn/updater.sh
> @@ -1,19 +1,8 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p curl jq common-updater-scripts nuget-to-nix
> +#! nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts

Don't think `-I nixpkgs=./.` happens by default, using the current nixpkgs checkout is still valuable id say. Other comments still seem useful to me, just took some liberties with applying them :)
