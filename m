From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Sun, 02 Oct 2022 18:45:44 +0000
Message-ID: <193033.rc985279862@nixpkgs.nixlore.dev>
In-Reply-To: <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r985279862
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
> @@ -3,44 +3,80 @@
> [...]
>  fi
> 
>  pkgs=$1
> -exclusions="${2:-/dev/null}"
> -tmpfile=$(mktemp /tmp/nuget-to-nix.XXXXXX)
> -trap "rm -f ${tmpfile}" EXIT
> +tmp=$(realpath "$(mktemp -td nuget-to-nix.XXXXXX)")
> +trap "rm -r $tmp" EXIT

Should use single quotes so that `$tmp` gets expanded upon `EXIT` instead of immidately.
```suggestion
trap 'rm -r $tmp' EXIT
```
