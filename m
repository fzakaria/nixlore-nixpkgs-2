From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seqtk: init at 1.3
Date: Sun, 04 Sep 2022 10:15:14 +0000
Message-ID: <189674.rc962287440@nixpkgs.nixlore.dev>
In-Reply-To: <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
References: <189674@nixpkgs.nixlore.dev> <189674.patch.2beb26b45be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189674#discussion_r962287440
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/seqtk/default.nix b/pkgs/applications/science/biology/seqtk/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-1Hw/lnoFQumuEJg1n2C6vnWkBa+VLiEiDrosghSm360=";
> +  };
> +
> +  buildInputs = [ zlib libdeflate isa-l ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $pname $out/bin

```suggestion
    runHook preInstall
    
    install -Dm755 -t $out/bin seqtk
    
    runHook postInstall
```
