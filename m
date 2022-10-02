From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Sun, 02 Oct 2022 19:11:27 +0000
Message-ID: <193033.rc985282832@nixpkgs.nixlore.dev>
In-Reply-To: <193033.rc985282100@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev> <193033.rc985282100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#discussion_r985282832
X-GitHub-Login: corngood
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

That was a mistake, at one point I had moved the file into $tmp, but put it back and forgot to undo this change.
