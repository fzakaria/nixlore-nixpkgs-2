From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_rocm-related:_5.3.3_=E2=86=92_5.4.0?=
Date: Sun, 04 Dec 2022 16:36:58 +0000
Message-ID: <204378.rc1038998086@nixpkgs.nixlore.dev>
In-Reply-To: <204378.rc1038937817@nixpkgs.nixlore.dev>
References: <204378@nixpkgs.nixlore.dev> <204378.rc1038937817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204378#discussion_r1038998086
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hip/default.nix b/pkgs/development/compilers/hip/default.nix
> @@ -172,6 +169,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      version="$(curl ''${GITHUB_TOKEN:+"-u \":$GITHUB_TOKEN\""} -sL "https://api.github.com/repos/ROCm-Developer-Tools/HIP/tags" | jq '.[].name | split("-") | .[1] | select( . != null )' --raw-output | sort -n | tail -1)"
> +
> +    IFS='.'
> +    read -a version_arr <<< "$version"
> +
> +    if [ "''${#version_arr[*]}" == 2 ]; then
> +      version="''${version}.0"
> +    fi

AFAIK prefixing the command with IFS should not persist IFS, but my bash is rusty so let me know if that isn't working as intended. (e.g.: IFS is still set)
