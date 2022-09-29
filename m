From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Thu, 29 Sep 2022 18:46:06 +0000
Message-ID: <193033.rc983911362@nixpkgs.nixlore.dev>
In-Reply-To: <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r983911362
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -5,42 +5,77 @@ set -euo pipefail
> [...]
> 
> -while read pkg_spec; do
> -  { read pkg_name; read pkg_version; } < <(
> -    # Build version part should be ignored: `3.0.0-beta2.20059.3+77df2220` -> `3.0.0-beta2.20059.3`
> -    sed -nE 's/.*<id>([^<]*).*/\1/p; s/.*<version>([^<+]*).*/\1/p' "$pkg_spec")
> +for index in "${sources[@]}"; do
> +  base_addresses[$index]=$(
> +    curl --compressed -fsL "$index" | \

See https://github.com/NixOS/nixpkgs/pull/181236/commits/8d79dfe6f0a9b6d8d0540889644904e07980af02
```suggestion
    curl --compressed --netrc -fsL "$index" | \
```
