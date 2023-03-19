From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk_7: 7.0.201 -> 7.0.202
Date: Sun, 19 Mar 2023 16:10:26 +0000
Message-ID: <221518.rc1141403233@nixpkgs.nixlore.dev>
In-Reply-To: <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
References: <221518@nixpkgs.nixlore.dev> <221518.patch.d093086a2b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221518#discussion_r1141403233
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -7,14 +7,16 @@ export PATH="@binPath@"
> [...]
> 
>  pkgs=$1
>  tmp=$(realpath "$(mktemp -td nuget-to-nix.XXXXXX)")
>  trap 'rm -r "$tmp"' EXIT
> -excluded_source=$(realpath "${2:-$tmp/empty}")
> +
> +touch "$tmp/empty"
> +excluded_list=$(realpath "${2:-$tmp/empty}")

```suggestion
excluded_list=$(realpath "${2:-/dev/null}")
```
Does the same thing, but without an extra file
