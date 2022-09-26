From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk: 6.0.400 -> 6.0.401
Date: Mon, 26 Sep 2022 12:31:17 +0000
Message-ID: <191962.rc979972217@nixpkgs.nixlore.dev>
In-Reply-To: <191962.rc976591636@nixpkgs.nixlore.dev>
References: <191962@nixpkgs.nixlore.dev> <191962.rc976591636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191962#discussion_r979972217
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -297,17 +297,32 @@ Examples:
> [...]
> +    # If patch was not specified, check if the package is already the latest version
> +    # If it is, exit early
> +    if [ "$patch_specified" == false ] && [ -f "./versions/${sem_version}.nix" ]; then
> +        current_version=$(nix-instantiate --eval -E "(import ./versions/${sem_version}.nix { \
> +            buildAspNetCore = { ... }: {}; \
> +            buildNetSdk = { ... }: {}; \
> +            buildNetRuntime = { version, ... }: version; \
> +            icu = null; }).runtime_${major_minor_underscore}" | jq -r)

Ah, that makes sense. I'm personally used to `nix eval` which has a `--raw` flag, but it doesn't look like `nix-instantiate` has any equivalent.
