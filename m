From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 12:47:25 +0000
Message-ID: <190129.rc965926238@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965452010@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965452010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965926238
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -106,7 +119,50 @@ stdenv.mkDerivation rec {
> [...]
> +                "$p" ||:
> +              patchelf \
> +                --set-rpath "${binary-rpath}" \
> +                "$p" ||:
> +            fi
> +          done
> +          # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
> +          find -exec touch -t 198001010000.00 {} +

Yeah, maybe you could restore the date after `patchelf` does its modifications?
patchelf should have an option for this really
