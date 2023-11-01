From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spip: init at unstable-2023-04-19
Date: Wed, 01 Nov 2023 12:04:51 +0000
Message-ID: <247476.rc1378713114@nixpkgs.nixlore.dev>
In-Reply-To: <247476.r1708074653@nixpkgs.nixlore.dev>
References: <247476@nixpkgs.nixlore.dev> <247476.r1708074653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247476#discussion_r1378713114
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/spip/default.nix b/pkgs/applications/science/biology/spip/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mkdir -p $out/bin
> +    cp SPiPv2.1_main.r $out/
> +    cp -r RefFiles $out/
> +    ln -s ${transcriptome19} $out/RefFiles/transcriptome_hg19.RData
> +    ln -s ${transcriptome38} $out/RefFiles/transcriptome_hg38.RData
> +    makeWrapper ${my-r-packages}/bin/Rscript $out/bin/spip \
> +      --add-flags "$out/SPiPv2.1_main.r"
> +'';

```suggestion
  installPhase =''
    runHook preInstall
  
    mkdir -p $out/bin
    cp SPiPv2.1_main.r $out/
    cp -r RefFiles $out/
    ln -s ${transcriptome19} $out/RefFiles/transcriptome_hg19.RData
    ln -s ${transcriptome38} $out/RefFiles/transcriptome_hg38.RData
    makeWrapper ${my-r-packages}/bin/Rscript $out/bin/spip \
      --add-flags "$out/SPiPv2.1_main.r"

    runHook postInstall
'';
```
