From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Sun, 02 Oct 2022 18:51:14 +0000
Message-ID: <193033.rc985280518@nixpkgs.nixlore.dev>
In-Reply-To: <193033.rc983904656@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.rc983904656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r985280518
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -5,42 +5,77 @@ set -euo pipefail
> [...]
> +        found=true
> +        break
> +      else
> +        if sha256=$(nix-prefetch-url "$url" 2>"$tmp"/error); then
> +          echo $package $version is available on $url, but was downloaded from ${base_addresses[$used_source]}$package/$version/$package.$version.nupkg 1>&2
> +          # exit 1
> +          found=true
> +          break

comment added
