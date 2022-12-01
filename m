From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readarr: init at 0.1.4.1596
Date: Thu, 01 Dec 2022 11:28:50 +0000
Message-ID: <203487.rc1036998665@nixpkgs.nixlore.dev>
In-Reply-To: <203487.patch.e7f54823b1f8@nixpkgs.nixlore.dev>
References: <203487@nixpkgs.nixlore.dev> <203487.patch.e7f54823b1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203487#discussion_r1036998665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/readarr/default.nix b/pkgs/servers/readarr/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share/${pname}-${version}}
> +    cp -r * $out/share/${pname}-${version}/.
> +    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Readarr \
> +      --add-flags "$out/share/${pname}-${version}/Readarr.dll" \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
> +        curl sqlite libmediainfo icu openssl ]}

```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ curl sqlite libmediainfo icu openssl ]}
```
