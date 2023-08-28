From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unstructured api init
Date: Mon, 28 Aug 2023 05:17:12 +0000
Message-ID: <251318.rc1306917630@nixpkgs.nixlore.dev>
In-Reply-To: <251318.patch.128321bca98a@nixpkgs.nixlore.dev>
References: <251318@nixpkgs.nixlore.dev> <251318.patch.128321bca98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251318#discussion_r1306917630
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unstructured-api/default.nix b/pkgs/servers/unstructured-api/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out $out/bin $out/lib
> +    cp -r . $out/lib
> +
> +    makeWrapper ${pythonEnv}/bin/uvicorn $out/bin/unstructured-api \
> +      --set NLTK_DATA ${unstructured_api_nltk_data} \
> +      --prefix PYTHONPATH : $out/lib \
> +      --add-flags "prepline_general.api.app:app"

```suggestion
      --add-flags "prepline_general.api.app:app"

  runHook postInstall
```
