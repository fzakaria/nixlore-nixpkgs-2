From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Sun, 02 Oct 2022 19:04:45 +0000
Message-ID: <193033.rc985282100@nixpkgs.nixlore.dev>
In-Reply-To: <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.patch.b60c9fd2fe52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r985282100
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
> @@ -188,18 +190,18 @@ stdenvNoCC.mkDerivation (args // {
> [...]
> +                echo -e "Path to the source: $tmp/src\nPath to the fake home: $tmp/home"
>              else
> -                rm -rf "$src" "$HOME"
> +                rm -rf "$tmp"
>              fi
> -
> -            # Since mktemp is used this will be empty if the script didnt succesfully complete
> -            ! test -s "$depsFile" && rm -rf "$depsFile"

Why was this removed?
