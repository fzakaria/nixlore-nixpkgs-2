From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: migrate buildDotnetModule update scripts to use fetch-deps
Date: Thu, 08 Sep 2022 19:08:01 +0000
Message-ID: <187359.rc966328482@nixpkgs.nixlore.dev>
In-Reply-To: <187359.rc965608794@nixpkgs.nixlore.dev>
References: <187359@nixpkgs.nixlore.dev> <187359.rc965608794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187359#discussion_r966328482
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/updater.sh b/pkgs/development/tools/omnisharp-roslyn/updater.sh
> @@ -29,38 +18,5 @@ fi
> [...]
> -    -property:FileVersion="${new_version//v}".0 \
> -    -property:InformationalVersion="${new_version//v}" \
> -    -property:RuntimeFrameworkVersion=6.0.0-preview.7.21317.1 \
> -    -property:RollForward=LatestMajor
> -done
> 
> -nuget-to-nix ./nuget_pkgs > "$deps_file"
> +$(nix-build -A omnisharp-roslyn.fetch-deps --no-out-link) "$deps_file"

Oh ok, guess that was some weird compatibility issue I had with all the changes I was making then
