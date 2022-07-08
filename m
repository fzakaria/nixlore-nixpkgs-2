From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Fri, 08 Jul 2022 06:36:42 +0000
Message-ID: <180299.rc916505992@nixpkgs.nixlore.dev>
In-Reply-To: <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r916505992
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  then ''
> +    install -D ./bun-linux-x64/bun $out/bin/bun
> +  ''
> +  else ''
> +    runHook preInstall
> +    install -D ./bun-darwin-${dist.arch}/bun $out/bin/bun
> +    runHook postInstall
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm 755 ./bun-${dist.short}-${dist.arch}/bun $out/bin
    runHook postInstall
  '';
```
