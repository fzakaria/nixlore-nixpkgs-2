From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashmq: init at 1.4.5
Date: Sun, 28 May 2023 12:40:30 +0000
Message-ID: <234581.rc1208538785@nixpkgs.nixlore.dev>
In-Reply-To: <234581.patch.bbefb9b2a3eb@nixpkgs.nixlore.dev>
References: <234581@nixpkgs.nixlore.dev> <234581.patch.bbefb9b2a3eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234581#discussion_r1208538785
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/flashmq/default.nix b/pkgs/servers/mqtt/flashmq/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nativeBuildInputs = [ cmake installShellFiles ];
> +
> +  buildInputs = [ openssl ];
> +
> +  installPhase = ''
> +    install -Dm755 flashmq -t $out/bin
> +    installManPage $src/man/*.{1,5}
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm755 flashmq -t $out/bin
    installManPage $src/man/*.{1,5}
    
    runHook postInstall
  '';
```
