From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: init at 21.10.6
Date: Mon, 24 Jan 2022 20:19:07 +0000
Message-ID: <152961.rc791119652@nixpkgs.nixlore.dev>
In-Reply-To: <152961.patch.1fb2d1e78404@nixpkgs.nixlore.dev>
References: <152961@nixpkgs.nixlore.dev> <152961.patch.1fb2d1e78404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152961#discussion_r791119652
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [jre wget which];
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    chmod +x $src
> +    mv $src $out/bin/$pname

```suggestion
    install -Dm755 $src $out/bin/nextflow
```
Usage of `pname` here makes it a bit harder to read IMO, with no benefits.
