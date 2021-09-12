From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 12 Sep 2021 14:24:30 +0000
Message-ID: <136039.rc706845843@nixpkgs.nixlore.dev>
In-Reply-To: <136039.patch.11ce48184547@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.patch.11ce48184547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r706845843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/prowlarr/default.nix b/pkgs/servers/prowlarr/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +    mkdir -p $out/{bin,share/${pname}-${version}}
> +    cp -r * $out/share/${pname}-${version}/.
> +
> +    makeWrapper "${dotnetCorePackages.netcore_3_1}/bin/dotnet" $out/bin/Prowlarr \
> +      --add-flags "$out/share/${pname}-${version}/Prowlarr.dll" \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
> +        curl sqlite libmediainfo mono openssl icu ]}

```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ curl sqlite libmediainfo mono openssl icu ]}
```
