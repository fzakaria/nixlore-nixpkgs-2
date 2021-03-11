From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jackett: 0.17.668 -> 0.17.677
Date: Thu, 11 Mar 2021 19:32:10 +0000
Message-ID: <115945.rc592663755@nixpkgs.nixlore.dev>
In-Reply-To: <115945.patch.3e41ea473218@nixpkgs.nixlore.dev>
References: <115945@nixpkgs.nixlore.dev> <115945.patch.3e41ea473218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115945#discussion_r592663755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
> @@ -15,11 +15,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    makeWrapper "${mono}/bin/mono" $out/bin/Jackett \
> -      --add-flags "$out/share/${pname}-${version}/JackettConsole.exe" \
> -      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ curl icu60 openssl zlib ]}
> +    makeWrapper "${dotnetCorePackages.netcore_3_1}/bin/dotnet" $out/bin/Jackett \
> +      --add-flags "$out/share/${pname}-${version}/jackett.dll" \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
> +          curl icu60 openssl zlib ]}

```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ curl icu60 openssl zlib ]}
```
