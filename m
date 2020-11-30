From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radarr: 0.2.0.1504 -> 3.0.0.4204
Date: Mon, 30 Nov 2020 00:05:42 +0000
Message-ID: <105356.rc532290528@nixpkgs.nixlore.dev>
In-Reply-To: <105356.rc532286733@nixpkgs.nixlore.dev>
References: <105356@nixpkgs.nixlore.dev> <105356.rc532286733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105356#discussion_r532290528
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/radarr/default.nix b/pkgs/servers/radarr/default.nix
> @@ -1,26 +1,37 @@
> [...]
>  
> -    makeWrapper "${mono}/bin/mono" $out/bin/Radarr \
> -      --add-flags "$out/share/${pname}-${version}/Radarr.exe" \
> +    makeWrapper "${dotnetCorePackages.netcore_3_1}/bin/dotnet" $out/bin/Radarr \
> +      --add-flags "$out/share/${pname}-${version}/Radarr.dll" \
>        --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [
> -          curl sqlite libmediainfo ]}
> +          curl sqlite libmediainfo mono openssl ]}

It uses a mono library and will crash if not in the path, but if launching only with mono it will complain that dotnet needs to be upgraded
