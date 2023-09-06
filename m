From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stone: init at 2.4
Date: Wed, 06 Sep 2023 16:08:03 +0000
Message-ID: <242169.rc1317522478@nixpkgs.nixlore.dev>
In-Reply-To: <242169.patch.049776a99cc1@nixpkgs.nixlore.dev>
References: <242169@nixpkgs.nixlore.dev> <242169.patch.049776a99cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242169#discussion_r1317522478
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/stone/default.nix b/pkgs/servers/stone/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  buildInputs = [ openssl ];
> +
> +  makeFlags = [ "linux-ssl" ];
> +
> +  installPhase = ''
> +    install -Dm755 stone -t $out/bin

```suggestion
    runHook preInstall
    install -Dm755 stone -t $out/bin
    runHook postInstall
```
