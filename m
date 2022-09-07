From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zecwallet: init at 1.8.3
Date: Wed, 07 Sep 2022 06:39:28 +0000
Message-ID: <190039.rc964439399@nixpkgs.nixlore.dev>
In-Reply-To: <190039.patch.454a4cb1de0e@nixpkgs.nixlore.dev>
References: <190039@nixpkgs.nixlore.dev> <190039.patch.454a4cb1de0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190039#discussion_r964439399
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zecwallet/default.nix b/pkgs/applications/blockchains/zecwallet/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  extraInstallCommands =
> +    let contents = appimageTools.extract { inherit pname version src; };
> +    in ''
> +      mv $out/bin/${pname}-${version} $out/bin/${pname}
> +
> +      install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Exec=AppRun' 'Exec=${pname}'

```suggestion
        --replace 'Exec=AppRun' 'Exec=$out/bin/${pname}'
```
