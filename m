From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: init at 16.20.4
Date: Thu, 17 Aug 2023 11:19:16 +0000
Message-ID: <247912.rc1297078284@nixpkgs.nixlore.dev>
In-Reply-To: <247912.patch.f6c1d1d593ce@nixpkgs.nixlore.dev>
References: <247912@nixpkgs.nixlore.dev> <247912.patch.f6c1d1d593ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247912#discussion_r1297078284
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/schemacrawler/default.nix b/pkgs/development/tools/schemacrawler/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    url = "https://github.com/schemacrawler/SchemaCrawler/releases/download/v${finalAttrs.version}/schemacrawler-${finalAttrs.version}-bin.zip";
> +    hash = "sha256-wNvFutxB34gjBCwVPIj/5jjjk0/IjH0EbD++FxxuweM=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

```suggestion
  installPhase = ''
    runHook preInstall
  
    mkdir -p $out/bin
```
