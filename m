From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Thu, 29 Sep 2022 19:17:49 +0000
Message-ID: <193033.rc983936669@nixpkgs.nixlore.dev>
In-Reply-To: <193033.rc983904656@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.rc983904656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r983936669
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

Not sure what you mean in your last sentence (do you mean current upstream nuget behaviour?), but unless something has changed upstream, the actual source used by nuget is non-deterministic.

There's some discussion of it here:

https://github.com/NuGet/Home/issues/3676

I believe it uses local sources first, but for the remote ones it's just whoever responds first.

You should be able to reproduce something like the example I posted at the top using the omnisharp-roslyn fetch script, since it has a bunch of sources specified.
