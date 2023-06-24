From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Sat, 24 Jun 2023 00:20:57 +0000
Message-ID: <239382.rc1240537430@nixpkgs.nixlore.dev>
In-Reply-To: <239382.rc1240448165@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.rc1240448165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240537430
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -43,7 +51,12 @@ for package in *; do
>      fi
>  
>      used_source="$(jq -r '.source' "$version"/.nupkg.metadata)"
> -    for source in "${sources[@]}"; do
> +    # This means a local source was used, which is likely in /nix/store/, so we

I'm actually running into this problem now, which is why it's still a WIP.

I thought this was well defined:

> For projects using the PackageReference format, NuGet uses local sources first, then sources on network shares, then HTTP sources, regardless of the order in the configuration files. NuGet always ignores the order of sources with restore operations.

https://learn.microsoft.com/en-us/nuget/consume-packages/configuring-nuget-behavior

However, it does appear to be non-deterministic as you suggested.
