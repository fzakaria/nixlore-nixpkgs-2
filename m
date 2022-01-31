From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: init at 21.10.6
Date: Mon, 31 Jan 2022 20:11:26 +0000
Message-ID: <152961.rc796026843@nixpkgs.nixlore.dev>
In-Reply-To: <152961.patch.1fb2d1e78404@nixpkgs.nixlore.dev>
References: <152961@nixpkgs.nixlore.dev> <152961.patch.1fb2d1e78404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152961#discussion_r796026843
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildInputs = [ jre wget which ];
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm755 $src $out/bin/nextflow
> +  '';

Just to make sure we don't override anything:
```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin
    install -Dm755 $src $out/bin/nextflow
    
    runHook postInstall
  '';
```
