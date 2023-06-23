From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: buildDotnetModule: exclude local references in fetch-deps
Date: Fri, 23 Jun 2023 21:55:27 +0000
Message-ID: <239382.rc1240438144@nixpkgs.nixlore.dev>
In-Reply-To: <239382.patch.09a2fadbcce6@nixpkgs.nixlore.dev>
References: <239382@nixpkgs.nixlore.dev> <239382.patch.09a2fadbcce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239382#discussion_r1240438144
X-GitHub-Login: mdarocha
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
> +    # don't need it in the lock file.
> +    if [[ ! -v base_addresses[$used_source] ]]; then
> +       continue

A warning would be useful here. 

Also maybe check if the source points to nix store and if it doesn't, error out? That would help catch problems with stuff like nuget.config improperly pointing to some random directory.
