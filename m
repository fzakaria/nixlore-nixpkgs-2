From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Thu, 29 Sep 2022 18:47:37 +0000
Message-ID: <193033.rc983912628@nixpkgs.nixlore.dev>
In-Reply-To: <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r983912628
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -5,42 +5,77 @@ set -euo pipefail
> [...]
> +            cat "$tmp/error" 1>&2
> +            exit 1
> +          fi
> +        fi
> +      fi
> +    done
> +
> +    if ! $found; then

Just to avoid explicitly having to set a default above
```suggestion
    if ! ${found:-false}; then
```
