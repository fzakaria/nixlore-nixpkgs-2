From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.77 -> 1.1.91
Date: Mon, 28 Mar 2022 13:42:07 +0000
Message-ID: <165756.rc836444523@nixpkgs.nixlore.dev>
In-Reply-To: <165756.patch.0b94920e8985@nixpkgs.nixlore.dev>
References: <165756@nixpkgs.nixlore.dev> <165756.patch.0b94920e8985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165756#discussion_r836444523
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ryujinx/updater.sh b/pkgs/applications/emulators/ryujinx/updater.sh
> @@ -1,33 +1,60 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils gnused curl common-updater-scripts nuget-to-nix nix-prefetch-git jq dotnet-sdk_6
> +#! nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl common-updater-scripts nuget-to-nix nix-prefetch-git jq dotnet-sdk_6

I don't think running this from the nixpkgs root will work, since the script writes to paths relative to the packages directory (`deps.nix`) and we read the old version from `./default.nix`. Maybe we could `pushd` into it?
