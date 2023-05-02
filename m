From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Tue, 02 May 2023 01:54:56 +0000
Message-ID: <228002.rc1182017382@nixpkgs.nixlore.dev>
In-Reply-To: <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.patch.71eb54d28659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1182017382
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/kavita/default.nix b/pkgs/servers/web-apps/kavita/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/lib/kavita
> +    ln -s $backend/lib/kavita-backend $out/lib/kavita/backend
> +    ln -s $frontend/lib/node_modules/kavita-webui/dist $out/lib/kavita/frontend
> +    ln -s $backend/bin/API $out/bin/kavita
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
  
    mkdir -p $out/bin $out/lib/kavita
    ln -s $backend/lib/kavita-backend $out/lib/kavita/backend
    ln -s $frontend/lib/node_modules/kavita-webui/dist $out/lib/kavita/frontend
    ln -s $backend/bin/API $out/bin/kavita
    
    runHook postInstall
  '';
```
